From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm_11: build from git
Date: Mon, 07 Jun 2021 09:16:51 +0000
Message-ID: <114828.c855760485@nixpkgs.nixlore.dev>
In-Reply-To: <114828@nixpkgs.nixlore.dev>
References: <114828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114828#issuecomment-855760485
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is somewhat offtopic here, sorry about that!

but is there a way to get llvmPackages_git binaries from hydra, without local recompilation?

this is what i'm doing in my `default.nix` for a project:
```
{}:

let

  # to use llvm from the unstable channel
  pkgs = import (fetchTarball https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz) {};
  #pkgs = import <nixpkgs> {};
  llvmPackages = pkgs.llvmPackages_git;

in

llvmPackages.clang.stdenv.mkDerivation {
  pname = "clasp";
  version = "unstable";

  src = ./.;

  nativeBuildInputs = with pkgs; [
    python git sbcl wafHook
    llvmPackages.llvm
    llvmPackages.clang
    libffi.dev boehmgc.dev
  ];

  buildInputs = with pkgs; [
    llvmPackages.libclang.out
    libffi boehmgc
    gmp zlib ncurses
    libelf libbsd boost
  ];

  buildTargets = "build_cboehm";
  installTargets = "install_cboehm";

  shellHook =
  ''
    alias ..='cd ..'
    alias ...='cd ../..'
  '';
}
```
