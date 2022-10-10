From: "Sean1708" <Sean1708@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p julia doesnt work on osx
Date: Mon, 10 Oct 2022 09:02:35 +0000
Message-ID: <192218.c1273001305@nixpkgs.nixlore.dev>
In-Reply-To: <192218@nixpkgs.nixlore.dev>
References: <192218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192218#issuecomment-1273001305
X-GitHub-Login: Sean1708
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wentasah It's still failing, at least it is for me:

```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix profile install --impure 'nixpkgs#julia_18'
error: builder for '/nix/store/h689slw5gi0simnynqhdrv2mqxkkmz1s-julia-1.8.2.drv' failed with exit code 2;
       last 10 log lines:
       > /private/tmp/nix-build-julia-1.8.2.drv-0/julia-1.8.2/contrib/install.sh 755 /private/tmp/nix-build-julia-1.8.2.drv-0/julia-1.8.2/contrib/julia-config.jl /private/tmp/nix-build-julia-1.8.2.drv-0/julia-1.8.2/usr/share/julia/
       > Warning: git information unavailable; versioning information limited
       > /nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash: line 1: xcode-select: command not found
       > /nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash: line 1: xcode-select: command not found
       > rm: cannot remove 'scratch/objconv/': No such file or directory
       > /nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash: line 1: unzip: command not found
       > make[1]: *** [/private/tmp/nix-build-julia-1.8.2.drv-0/julia-1.8.2/deps/objconv.mk:11: scratch/objconv/source-extracted] Error 127
       > make[1]: *** Waiting for unfinished jobs....
       > rm: cannot remove 'scratch/dsfmt-2.2.4/': No such file or directory
       > make: *** [Makefile:60: julia-deps] Error 2
       For full logs, run 'nix log /nix/store/h689slw5gi0simnynqhdrv2mqxkkmz1s-julia-1.8.2.drv'.

$ nix log /nix/store/h689slw5gi0simnynqhdrv2mqxkkmz1s-julia-1.8.2.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/bapalpix5agr1442plsbgrjn90k9dny0-julia-1.8.2-full.tar.gz
source root is julia-1.8.2
setting SOURCE_DATE_EPOCH to timestamp 1664488064 of file julia-1.8.2/deps/srccache/objconv.zip
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/75p50vzzy0199hqmhkmv400xw524ldwn-julia-hardcoded-libs.patch
patching file stdlib/MbedTLS_jll/src/MbedTLS_jll.jl
patching file stdlib/libLLVM_jll/src/libLLVM_jll.jl
patching file stdlib/nghttp2_jll/src/nghttp2_jll.jl
patching file stdlib/LibGit2_jll/src/LibGit2_jll.jl
patching file stdlib/OpenLibm_jll/src/OpenLibm_jll.jl
applying patch /nix/store/jl74akw7jnzgga6m2g7yk5l6i5j599yv-julia-libunwind-1.6.patch
patching file src/debuginfo.cpp
Hunk NixOS/nixpkgs#1 succeeded at 292 (offset 2 lines).
applying patch /nix/store/8ms0pr3zm2s51dxax7l30b6mf7zgbh0k-0001-skip-symlink-system-libraries.patch
patching file base/Makefile
applying patch /nix/store/jrw6l4p7z2nd32ymdibwhda8161b5d17-0002-skip-building-doc.patch
patching file Makefile
applying patch /nix/store/qidv3kszm3x9yxy0fj5idfhdj3wc55vh-0003-skip-failing-tests.patch
patching file test/Makefile
applying patch /nix/store/f20bhd1kbv20b77wx6j8ghnyc6h8c85p-0004-ignore-absolute-path-when-loading-library.patch
patching file cli/loader_lib.c
patching script interpreter paths in .
./contrib/prepare_release.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./contrib/delete-all-rpaths.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./contrib/tsan/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash"
./contrib/check-whitespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./contrib/fixup-rpath.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./contrib/install.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./contrib/new-stdlib.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./contrib/mac/app/renotarize_dmg.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash"
./contrib/mac/app/notarize_check.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash"
./contrib/asan/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash"
./contrib/asan/check.jl: interpreter directive changed from "#!/bin/bash" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash"
./contrib/fixup-libgfortran.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./contrib/normalize_triplet.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/w4agbx5b17d57jij2i4klv67r8qnl6g3-python3-3.10.7/bin/python"
./contrib/commit-name.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./contrib/codesign.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./contrib/download_cmake.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./contrib/fixup-libstdc++.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./deps/tools/jldownload: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./deps/tools/jlchecksum: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./deps/patches/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
./src/flisp/bootstrap.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/sh"
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./deps/patches/config.sub
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8 -l8 SHELL=/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash prefix=\$\(out\) USE_BINARYBUILDER=0 USE_SYSTEM_CSL=1 USE_SYSTEM_LLVM=0 USE_SYSTEM_LIBUNWIND=1 USE_SYSTEM_PCRE=1 USE_SYSTEM_LIBM=0 USE_SYSTEM_OPENLIBM=0 USE_SYSTEM_DSFMT=0 USE_SYSTEM_LIBBLASTRAMPOLINE=0 USE_SYSTEM_BLAS=0 USE_SYSTEM_LAPACK=0 USE_SYSTEM_GMP=1 USE_SYSTEM_MPFR=1 USE_SYSTEM_LIBSUITESPARSE=0 USE_SYSTEM_LIBUV=0 USE_SYSTEM_UTF8PROC=1 USE_SYSTEM_MBEDTLS=1 USE_SYSTEM_LIBSSH2=1 USE_SYSTEM_NGHTTP2=1 USE_SYSTEM_CURL=1 USE_SYSTEM_LIBGIT2=1 USE_SYSTEM_PATCHELF=1 USE_SYSTEM_LIBWHICH=1 USE_SYSTEM_ZLIB=1 USE_SYSTEM_P7ZIP=1 PCRE_INCL_PATH=/nix/store/zxx67fsa1rkacj0rkfqyy0gjrlkbv6qa-pcre2-10.40-dev/include/pcre2.h
Warning: git information unavailable; versioning information limited
/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash: line 1: xcode-select: command not found
/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash: line 1: xcode-select: command not found
Copying in usr/share/man/man1/julia.1
Creating usr/etc/julia/startup.jl
/private/tmp/nix-build-julia-1.8.2.drv-0/julia-1.8.2/contrib/install.sh 755 /private/tmp/nix-build-julia-1.8.2.drv-0/julia-1.8.2/contrib/julia-config.jl /private/tmp/nix-build-julia-1.8.2.drv-0/julia-1.8.2/usr/share/julia/
Warning: git information unavailable; versioning information limited
/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash: line 1: xcode-select: command not found
/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash: line 1: xcode-select: command not found
rm: cannot remove 'scratch/objconv/': No such file or directory
/nix/store/a21jngr2a6gxln6nifn4xw9k5l8kda3l-bash-5.1-p16/bin/bash: line 1: unzip: command not found
make[1]: *** [/private/tmp/nix-build-julia-1.8.2.drv-0/julia-1.8.2/deps/objconv.mk:11: scratch/objconv/source-extracted] Error 127
make[1]: *** Waiting for unfinished jobs....
rm: cannot remove 'scratch/dsfmt-2.2.4/': No such file or directory
make: *** [Makefile:60: julia-deps] Error 2

$ nix run 'nixpkgs#nix-info'
system: "aarch64-darwin", multi-user?: yes, version: nix-env (Nix) 2.11.1, channels(root): "nixpkgs", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixpkgs

$ sw_vers
ProductName:	macOS
ProductVersion:	12.6
BuildVersion:	21G115
```

Seems like there's some differences in the commands that are needed on Darwin (specifically `xcode-select` and `unzip`) that aren't being provided by the derivation.
