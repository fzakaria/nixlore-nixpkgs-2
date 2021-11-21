From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gccForLibs` can be updated for `llvmPackages_X.stdenv` for `i686Linux`
Date: Sun, 21 Nov 2021 11:40:01 +0000
Message-ID: <146865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146865
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [X] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: `i686Linux.llvmPackages_XX.stdenv`

Currently, the `stdenv` for `clang` based `stdenv`s is using an outdated `gccForLibs`.
I have tested `gcc10` and `gcc11` with `llvmPackages_10` and `llvmPackages_11` and I did not encounter any issues when compiling an LLVM source tree.

This is what I have tested:
```nix
  stdenv_clang = pkgs.overrideCC pkgs.stdenv
    (pkgs.clang_10.override ({ gccForLibs = pkgs.gcc.cc; }));
```
current version: `gcc 6.5`
desired version: `gcc10`+

###### Notify maintainers

maintainers:

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146865
