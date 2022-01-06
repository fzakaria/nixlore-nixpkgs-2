From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsLLVM.llvmPackages.stdenv does not work: fatal error: 'cstdio' file not found
Date: Thu, 06 Jan 2022 19:13:14 +0000
Message-ID: <153759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153759
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsLLVM` should provide `libc++` headers, but it does not. I initially observed it on `pkgsLLVM.mold` which uses `llvmPackages_latest.stdenv`.

Here is the one-liner reproducer:

good:
```
$ nix build --impure --expr 'with import ./. {}; llvmPackages.stdenv.mkDerivation { name = "d"; unpackPhase = "srcs=foo.cc; echo \"#include <cstdio>\" > $srcs"; buildPhase = "$CXX -c $srcs -o $out"; installPhase= " "; }' -L

d> unpacking sources
d> patching sources
d> configuring
d> no configure script, doing nothing
d> building
d> installing
d> post-installation fixup
d> shrinking RPATHs of ELF executables and libraries in /nix/store/dw557ng62rbvnhw5jmqll3xlkz4z79qq-d
d> shrinking /nix/store/dw557ng62rbvnhw5jmqll3xlkz4z79qq-d
d> patchelf: wrong ELF type
d> strip is /nix/store/185kz4r9brb1lay70w025287l11lb5y0-clang-wrapper-7.1.0/bin/strip
d> patching script interpreter paths in /nix/store/dw557ng62rbvnhw5jmqll3xlkz4z79qq-d
d> checking for references to /build/ in /nix/store/dw557ng62rbvnhw5jmqll3xlkz4z79qq-d...
d> patchelf: wrong ELF type
```
bad:
```
$ nix build --impure --expr 'with import ./. {}; pkgsLLVM.llvmPackages.stdenv.mkDerivation { name = "d"; unpackPhase = "srcs=foo.cc; echo \"#include <cstdio>\" > $srcs"; buildPhase = "$CXX -c $srcs -o $out"; installPhase= " "; }' -L

d-x86_64-unknown-linux-gnu> unpacking sources
d-x86_64-unknown-linux-gnu> patching sources
d-x86_64-unknown-linux-gnu> configuring
d-x86_64-unknown-linux-gnu> no configure script, doing nothing
d-x86_64-unknown-linux-gnu> building
d-x86_64-unknown-linux-gnu> foo.cc:1:10: fatal error: 'cstdio' file not found
d-x86_64-unknown-linux-gnu> #include <cstdio>
d-x86_64-unknown-linux-gnu>          ^~~~~~~~
```
Note: `<cstdio>` is not in the visible path.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153759
