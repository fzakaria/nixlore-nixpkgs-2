From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiling to Darwin with llvmPackages_15 causes infinite recursion on cctools
Date: Mon, 06 Mar 2023 18:52:21 +0000
Message-ID: <219866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219866
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am trying to set up a build toolchain for quasi-static binaries (cf. #214611 ) on Darwin, and that requires me to go through cross-compilation.

Whenever I try to set up a cross-compiler to utilize static `libc++`, I'm hitting an infinite recursion at `cctools-binutils-darwin-wrapper-973.0.1`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Cross-compile on `x86_64-darwin` targeting `x86_64-darwin` (`isStatic = true`)
2. Evaluate `nixStatic` from [this overlay](https://github.com/nixie-dev/nixie/blob/master/nixpkgs-darwin-static.nix)
3. Infinite recursion hit

### Expected behavior
The compiler evaluates properly, allowing for compilation with only static libraries.

### ~~Screenshots~~ Backtrace
Please find them [here](https://gist.github.com/Thesola10/1c008e920fddf12bde29e023162b4e31)

### Additional context
Older versions of `llvmPackages` cause infinite recursion around `stdenv`, which has been fixed by `llvmPackages_15`, I'm told.

### Notify maintainers

### Metadata
#### Hackintosh VM
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(melancholy): `"nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/melancholy/.nix-defexpr/channels/nixpkgs`

#### Host, on which eval was also attempted
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(karim): `"sops, nixgl, nixos-22.11, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/karim/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219866
