From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cross bootstrapping logic fixes benefitting llvmPackages
Date: Fri, 07 Jan 2022 07:43:36 +0000
Message-ID: <153790.r846351780@nixpkgs.nixlore.dev>
In-Reply-To: <153790@nixpkgs.nixlore.dev>
References: <153790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153790#pullrequestreview-846351780
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CXX header discovery https://github.com/NixOS/nixpkgs/issues/153759 for me, but does not fix library discovery. If I extend original example to linking it still fails. Expected?
```
$ nix build --impure --expr 'with import ./. {}; pkgsLLVM.llvmPackages.stdenv.mkDerivation { name = "d"; unpackPhase = "srcs=foo.cc; echo \"#include <cstdio>\" > $srcs"; buildPhase = "$CXX -c $srcs -o $out"; installPhase= " "; }' -L
d-x86_64-unknown-linux-gnu> unpacking sources
d-x86_64-unknown-linux-gnu> patching sources
d-x86_64-unknown-linux-gnu> configuring
d-x86_64-unknown-linux-gnu> no configure script, doing nothing
d-x86_64-unknown-linux-gnu> building
d-x86_64-unknown-linux-gnu> installing
d-x86_64-unknown-linux-gnu> post-installation fixup
d-x86_64-unknown-linux-gnu> shrinking RPATHs of ELF executables and libraries in /nix/store/ihrim8idfjyj310kkiz818nlnvqpg7gk-d-x86_64-unknown-linux-gnu
d-x86_64-unknown-linux-gnu> shrinking /nix/store/ihrim8idfjyj310kkiz818nlnvqpg7gk-d-x86_64-unknown-linux-gnu
d-x86_64-unknown-linux-gnu> patchelf: wrong ELF type
d-x86_64-unknown-linux-gnu> x86_64-unknown-linux-gnu-strip is /nix/store/ap467qy2w3hafl74z87php1ccd55ff2h-llvm-binutils-13.0.0/bin/x86_64-unknown-linux-gnu-strip
d-x86_64-unknown-linux-gnu> patching script interpreter paths in /nix/store/ihrim8idfjyj310kkiz818nlnvqpg7gk-d-x86_64-unknown-linux-gnu
d-x86_64-unknown-linux-gnu> checking for references to /build/ in /nix/store/ihrim8idfjyj310kkiz818nlnvqpg7gk-d-x86_64-unknown-linux-gnu...
d-x86_64-unknown-linux-gnu> patchelf: wrong ELF type
[nz] ~/n:nix build --impure --expr 'with import ./. {}; pkgsLLVM.llvmPackages.stdenv.mkDerivation { name = "d"; unpackPhase = "srcs=foo.cc; echo \"#include <cstdio>\nint main(){}\" > $srcs"; buildPhase = "$CXX $srcs -o $out"; installPhase= " "; }' -L
d-x86_64-unknown-linux-gnu> unpacking sources
d-x86_64-unknown-linux-gnu> patching sources
d-x86_64-unknown-linux-gnu> configuring
d-x86_64-unknown-linux-gnu> no configure script, doing nothing
d-x86_64-unknown-linux-gnu> building
d-x86_64-unknown-linux-gnu> x86_64-unknown-linux-gnu-ld: error: cannot open crtbegin.o: No such file or directory
d-x86_64-unknown-linux-gnu> x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc_s
d-x86_64-unknown-linux-gnu> x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc
d-x86_64-unknown-linux-gnu> x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc_s
d-x86_64-unknown-linux-gnu> x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc
d-x86_64-unknown-linux-gnu> x86_64-unknown-linux-gnu-ld: error: cannot open crtend.o: No such file or directory
d-x86_64-unknown-linux-gnu> clang-13: error: linker command failed with exit code 1 (use -v to see invocation)
```
