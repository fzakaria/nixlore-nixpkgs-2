From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-language-server-0.36.2 not supported for interpreter python3.9 on Nixos 21.11?
Date: Thu, 23 Dec 2021 01:35:42 +0000
Message-ID: <151659.c999980126@nixpkgs.nixlore.dev>
In-Reply-To: <151659@nixpkgs.nixlore.dev>
References: <151659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151659#issuecomment-999980126
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

file shell.nix:
with import <nixpkgs> {};
with pkgs.python3Packages;

buildPythonPackage rec {
  name = "spyder_latest";
  src = /gh/prehonor/gitproject/spyder;
  nativeBuildInputs = [ pyqtwebengine.wrapQtAppsHook ];
  propagatedBuildInputs = [ intervaltree jedi pycodestyle psutil rope numpy scipy matplotlib pylint keyring
    numpydoc qtconsole qtawesome nbconvert mccabe pyopengl cloudpickle spyder-kernels
    pygments qtpy pyzmq chardet pyqtwebengine qdarkstyle watchdog
    atomicwrites pyxdg diff-match-patch three-merge pyls-black pyls-spyder
    flake8 textdistance ];
}

nix-shell shell.nix :
 I got python-language-server-0.36.2 not supported for interpreter python3.9,how to take python-lsp-server stead of python-language-server
