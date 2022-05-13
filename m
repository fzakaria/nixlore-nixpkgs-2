From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [GCC] GCC12 on darwin build failed
Date: Fri, 13 May 2022 15:16:40 +0000
Message-ID: <172877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172877
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p gcc12` on darwin

### Build log
```
these 2 derivations will be built:
  /nix/store/v6564n3g54yamvs5igwd7fxw1v20iy2q-gcc-12.1.0.drv
  /nix/store/yk9mlvwmirr6hisp29iavr84x6rbcx7j-gcc-wrapper-12.1.0.drv
building '/nix/store/v6564n3g54yamvs5igwd7fxw1v20iy2q-gcc-12.1.0.drv'...
$CPATH is `/nix/store/w05k1yl7rqp0r5kkv0gd7hwq0848disd-zlib-1.2.12-dev/include'
$LIBRARY_PATH is `/nix/store/1i1295xbxdrglg708k8dcj9pm4wzwgss-zlib-1.2.12/lib'
unpacking sources
unpacking source archive /nix/store/7q61yv362vhm6a57zb3r44kjxl6gm9rz-gcc-12.1.0.tar.xz
source root is gcc-12.1.0
setting SOURCE_DATE_EPOCH to timestamp 1651823622 of file gcc-12.1.0/MD5SUMS
patching sources
applying patch /nix/store/9577hmdlmhki67cg8ar85cvidyg7xr7p-gcc-12-no-sys-dirs.patch
patching file gcc/cppdefault.cc
patching file gcc/gcc.cc
Hunk #1 succeeded at 1593 (offset 431 lines).
applying patch /nix/store/k346ih554hrnzq136jps90xq7v11z3vc-no-sys-dirs-riscv.patch
patching file gcc/config/riscv/linux.h
Hunk #1 succeeded at 71 (offset 2 lines).
applying patch /nix/store/1k9p32i6rm4d9i854iwjq9w44x6r2hd6-gnat-cflags-11.patch
patching file gcc/ada/gcc-interface/Makefile.in
Hunk #2 succeeded at 199 (offset 1 line).
patching file libada/Makefile.in
Hunk #1 succeeded at 61 with fuzz 2 (offset 2 lines).
applying patch /nix/store/bx3k6fjl3jx85c1w28ng73gdwka0kbpz-gcc-12-gfortran-driving.patch
patching file gcc/fortran/gfortranspec.cc
Hunk #1 succeeded at 426 (offset -35 lines).
applying patch /nix/store/632b0y5mkcdwbsw2g3xh5qznw2vv5axr-ppc-musl.patch
patching file gcc/config/rs6000/sysv4.h
Hunk #1 succeeded at 965 (offset -31 lines).
patching script interpreter paths in ./libiberty/configure
./libiberty/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libbacktrace/configure
./libbacktrace/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libatomic/configure
./libatomic/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libobjc/configure
./libobjc/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libsanitizer/configure
./libsanitizer/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libgcc/configure
./libgcc/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./intl/configure
./intl/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libssp/configure
./libssp/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./liboffloadmic/configure
./liboffloadmic/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./liboffloadmic/plugin/configure
./liboffloadmic/plugin/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libada/configure
./libada/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libgfortran/configure
./libgfortran/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./gcc/configure
./gcc/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./zlib/configure
./zlib/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./gnattools/configure
./gnattools/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libstdc++-v3/configure
./libstdc++-v3/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libphobos/configure
./libphobos/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libcody/configure
./libcody/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libgo/configure
./libgo/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libitm/configure
./libitm/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libgomp/configure
./libgomp/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./gotools/configure
./gotools/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libcc1/configure
./libcc1/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./lto-plugin/configure
./lto-plugin/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./c++tools/configure
./c++tools/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./fixincludes/configure
./fixincludes/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libdecnumber/configure
./libdecnumber/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libvtv/configure
./libvtv/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libquadmath/configure
./libquadmath/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libffi/configure
./libffi/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
patching script interpreter paths in ./libcpp/configure
./libcpp/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
substitute(): ERROR: file 'gcc/config/darwin-c.c' does not exist
error: builder for '/nix/store/v6564n3g54yamvs5igwd7fxw1v20iy2q-gcc-12.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > ./libdecnumber/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
       > patching script interpreter paths in ./libvtv/configure
       > ./libvtv/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
       > patching script interpreter paths in ./libquadmath/configure
       > ./libquadmath/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
       > patching script interpreter paths in ./libffi/configure
       > ./libffi/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
       > patching script interpreter paths in ./libcpp/configure
       > ./libcpp/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/1kkhc1nyadqkb0c63dpzrsp8pb0bwj3l-bash-5.1-p16/bin/sh"
       > substitute(): ERROR: file 'gcc/config/darwin-c.c' does not exist
       For full logs, run 'nix log /nix/store/v6564n3g54yamvs5igwd7fxw1v20iy2q-gcc-12.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/yk9mlvwmirr6hisp29iavr84x6rbcx7j-gcc-wrapper-12.1.0.drv' failed to build
```

### Additional context

The package gcc12 is very new

### Notify maintainers
@Synthetica9 I hope you're the right person to ping about gcc problems :)

### Metadata

`❯ nix-shell -p nix-info --run "nix-info -m"`
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172877
