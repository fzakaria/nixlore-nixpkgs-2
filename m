From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `i686`: with and without SSE2
Date: Sat, 31 Jul 2021 13:45:38 +0000
Message-ID: <132217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132217
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages except that `i686` platform supports SSE2, some other except that it does not.

Could it be explicitly specified and enforced closure-wide?
There is already `hostPlatform.gcc.fpu` and `hostPlatform.gcc.float-abi` for `aarch32`, but not for `i686`.

https://github.com/NixOS/nixpkgs/blob/7629209756e50d45e0b69e7102f548071937a97c/pkgs/development/compilers/go/1.14.nix#L208

https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/compilers/julia/1.0.nix#L125

https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/libraries/gmp/4.3.2.nix#L19-L20

https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/compilers/go/2-dev.nix#L203

https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/pharo/vm/build-vm.nix#L88

https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/tools/misc/fontforge/default.nix#L44-L45

https://github.com/NixOS/nixpkgs/pull/118917 **rustc: prevent SSE2 instructions in i686 output**

https://github.com/NixOS/nixpkgs/pull/50536 **xercesc: disable SSE2 extension**

https://github.com/NixOS/nixpkgs/pull/2111 **Cabal builder: enable SSE2 on i686**

Arguments for `SSE2` support:
1. performance (387 support is dropped by golang falling back to softfloat)
2. reproducible output of `imagemagick`, `pngquant`, `fontforge` so icons and fonts will be the same on `i686`, `x86_64` and `aarch64`; the difference is because 387 is 80-bit and SSE2 is 64-bit

Against:
1. compatibility with embedded and non-Intel/AMD `i686` which lack SSE2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132217
