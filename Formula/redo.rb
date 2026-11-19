class Redo < Formula
  desc "Small script that executes any program recursively in a directory tree"
  homepage "https://vbwx.github.io/redo/"
  url "https://github.com/vbwx/redo.git", tag: "v2.7", revision: "c7b230454e52a81fb4c0b6e1ed38b6c3be91d89f"
  license "MIT"
  head "https://github.com/vbwx/redo.git", branch: "master"

  def install
    bin.install "redo"
    bash_completion.install "completion/redo"
    zsh_completion.install "completion/_redo"
  end

  test do
    mkdir "x"
    output = shell_output("#{bin}/redo x echo \\$DIR \\$LEAF")
    assert_equal("x 1", output)
  end
end
