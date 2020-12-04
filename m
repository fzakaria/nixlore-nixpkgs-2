From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg_turbo: apply cmake patch for darwin
Date: Fri, 04 Dec 2020 17:24:53 +0000
Message-ID: <105886.c738909466@nixpkgs.nixlore.dev>
In-Reply-To: <105886@nixpkgs.nixlore.dev>
References: <105886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105886#issuecomment-738909466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building with the old cmake version did not succeed:

```
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_CXX_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_FIND_USE_PACKAGE_REGISTRY
    CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY


-- Build files have been written to: /private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-libjpeg-turbo-2.0.6.drv-0/source/build
cmake: enabled parallel building
building
build flags: -j4 -l4 SHELL=/nix/store/pmmh1dl7kmxi2xpagknl9qqa4wr7vv9c-bash-4.4-p23/bin/bash
Scanning dependencies of target wrjpgcom
Scanning dependencies of target simd
Scanning dependencies of target rdjpgcom
[  1%] Building C object CMakeFiles/wrjpgcom.dir/wrjpgcom.c.o
[  1%] Building ASM_NASM object simd/CMakeFiles/simd.dir/x86_64/jsimdcpu.asm.o
[  2%] Building C object CMakeFiles/rdjpgcom.dir/rdjpgcom.c.o
x86_64: fatal: more than one input file specified: /private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-libjpeg-turbo-2.0.6.drv-0/source/simd/x86_64/jsimdcpu.asm

make[2]: *** [simd/CMakeFiles/simd.dir/build.make:87: simd/CMakeFiles/simd.dir/x86_64/jsimdcpu.asm.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:562: simd/CMakeFiles/simd.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  3%] Linking C executable wrjpgcom
[  4%] Linking C executable rdjpgcom
[  4%] Built target wrjpgcom
[  4%] Built target rdjpgcom
make: *** [Makefile:160: all] Error 2
builder for '/nix/store/43rpa3c2qfb5w6xrfzpxxw91y399d48p-libjpeg-turbo-2.0.6.drv' failed with exit code 2
error: build of '/nix/store/43rpa3c2qfb5w6xrfzpxxw91y399d48p-libjpeg-turbo-2.0.6.drv' failed
┏━ Currently building:
```
