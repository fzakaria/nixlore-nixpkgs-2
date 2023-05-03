From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clang: bind linker on compiling clang
Date: Wed, 03 May 2023 18:05:09 +0000
Message-ID: <220595.c1533486513@nixpkgs.nixlore.dev>
In-Reply-To: <220595@nixpkgs.nixlore.dev>
References: <220595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220595#issuecomment-1533486513
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build -f. pkgsCross.wasi32.stdenv.cc.bintools --show-trace |& fgrep attribute

       … while evaluating the attribute 'llvmPackages.clangUseLLVM'
         whose name attribute is located at /home/slyfox/dev/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:303:7
       … while evaluating attribute 'stdenv' of derivation 'wasilibc-static-wasm32-unknown-wasi-19'
         whose name attribute is located at /home/slyfox/dev/git/nixpkgs-master/pkgs/stdenv/generic/default.nix:93:14
       … while evaluating attribute 'defaultNativeBuildInputs' of derivation 'stdenv-linux'
         whose name attribute is located at /home/slyfox/dev/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:303:7
       … while evaluating attribute 'cc' of derivation 'wasm32-unknown-wasi-clang-wrapper-12.0.1'
         whose name attribute is located at /home/slyfox/dev/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:303:7
       … while evaluating attribute 'cmakeFlags' of derivation 'clang-12.0.1'
```
`wasi32` is a `useLLVM = true` target.

It's a recursion in `bintools` (`llvm`) <-> `clang` toolchain (also `llvm`). `pkgs/development/compilers/llvm/12/default.nix` has a bit of logic around untangling interdependencies between the two. I don't pretend to understand it. Maybe somebody from llvm team knows.
