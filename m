From: "caiguo37" <caiguo37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sat, 07 Oct 2023 15:40:52 +0000
Message-ID: <247766.c1751741304@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1751741304
X-GitHub-Login: caiguo37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the right place for feedback，I tried to build with `nix flake update --override-input nixpkgs github:NixOS/nixpkgs/gnome` but failed.
```
7/7 libwacom:all / pytest                               TIMEOUT        30.10s   killed by signal 15 SIGTERM
```
```bash
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/m28pilhlr2nh5gmak10249h5zfr6r852-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
patching script interpreter paths in test/check-files-in-git.sh
test/check-files-in-git.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/a8w67q55l14fn4p47gbn804m6pwwhxr9-bash-5.2-p15/bin/bash"
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/lib --libexecdir=/nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/libexec         --bindir=/nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/bin --sbindir=/nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/sbin         --includedir=/nix/store/8rdqqgzxz7sf0ldiwqdsrlcd1pjqfqcc-libwacom-2.7.0-dev/include         --mandir=/nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/share/man --infodir=/nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/share/info         --localedir=/nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0 -Dtests=enabled 
[1mThe Meson build system[0m
Version: 1.2.0
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mlibwacom[0m
Project version: [1m2.7.0[0m
C compiler for the host machine: [1mgcc[0m (gcc 12.3.0 "gcc (GCC) 12.3.0")
C linker for the host machine: [1mgcc[0m ld.bfd 2.40
Host machine cpu family: [1mx86[0m
Host machine cpu: [1mi686[0m
Program python3 found: [1;32mYES[0m (/nix/store/sn9ilwj7xj1605q5n9mj64l8d5pi8xdh-python3-3.10.12/bin/python3)
Compiler for C supports arguments -Wno-unused-parameter: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-prototypes: [1;32mYES[0m 
Compiler for C supports arguments -Wstrict-prototypes: [1;32mYES[0m 
Compiler for C supports arguments -Wundef: [1;32mYES[0m 
Compiler for C supports arguments -Wlogical-op: [1;32mYES[0m 
Compiler for C supports arguments -Wpointer-arith: [1;32mYES[0m 
Compiler for C supports arguments -Wuninitialized: [1;32mYES[0m 
Compiler for C supports arguments -Winit-self: [1;32mYES[0m 
Compiler for C supports arguments -Wstrict-prototypes: [1;32mYES[0m [1;34m(cached)[0m
Compiler for C supports arguments -Wimplicit-fallthrough: [1;32mYES[0m 
Compiler for C supports arguments -Wredundant-decls: [1;32mYES[0m 
Compiler for C supports arguments -Wincompatible-pointer-types: [1;32mYES[0m 
Compiler for C supports arguments -Wformat=2: [1;32mYES[0m 
Compiler for C supports arguments -Wsign-compare: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-declarations: [1;32mYES[0m 
Found pkg-config: [1m/nix/store/3rwmyl8is0snw2kp73qs5fi151qv8dmc-pkg-config-wrapper-0.29.2/bin/pkg-config[0m (0.29.2)
Run-time dependency [1mgudev-1.0[0m found: [1;32mYES[0m [36m238[0m
Run-time dependency [1mglib-2.0[0m found: [1;32mYES[0m [36m2.78.0[0m
Checking for function "[1mg_memdup2[0m" with dependency glib-2.0: [1;32mYES[0m 
Program [1mtest/check-files-in-git.sh[0m found: [1;32mYES[0m (/build/source/test/check-files-in-git.sh)
Program [1mpytest-3[0m found: [1;31mNO[0m
Configuring [1mlibwacom-show-stylus[0m using configuration
Program [1mdoxygen[0m skipped: feature [1mdocumentation[0m disabled
Did not find CMake 'cmake'
Found CMake: [1;31mNO[0m
Run-time dependency [1mlibxml-2.0[0m found: [1;31mNO[0m (tried pkgconfig and cmake)
Library [1mdl[0m found: [1;32mYES[0m
Program [1mvalgrind[0m found: [1;32mYES[0m (/nix/store/8643wsgl1nvig30icd451m0qglxzycwy-valgrind-3.21.0/bin/valgrind)
Program python3 (libevdev, pyudev, pytest) found: [1;32mYES[0m (/nix/store/sn9ilwj7xj1605q5n9mj64l8d5pi8xdh-python3-3.10.12/bin/python3.10) modules: libevdev, pyudev, pytest
Program [1mpytest[0m found: [1;32mYES[0m (/nix/store/4y6a0girkxyy4kmvsc9cs7kh4z3q9sfy-python3.10-pytest-7.4.0/bin/pytest)
Configuring [1mconfig.h[0m using configuration
Build targets in project: [1m12[0m
[1mNOTICE:[0m Future-deprecated features used:
 * 0.64.0: {'copy arg in configure_file'}

libwacom [36m2.7.0[0m

  [1mUser defined options[0m
    auto_features: enabled
    bindir       : /nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/bin
    buildtype    : plain
    includedir   : /nix/store/8rdqqgzxz7sf0ldiwqdsrlcd1pjqfqcc-libwacom-2.7.0-dev/include
    infodir      : /nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/share/info
    libdir       : /nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/lib
    libexecdir   : /nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/libexec
    localedir    : /nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/share/locale
    mandir       : /nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/share/man
    prefix       : /nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0
    sbindir      : /nix/store/7kgcnwcv8pdwzds16wk8k3nhdmlkc6yx-libwacom-2.7.0/sbin
    wrap_mode    : nodownload
    tests        : enabled

Found ninja-1.11.1 at /nix/store/9gvrp0ywlrcbwpj0p3lk77izfslhkzi4-ninja-1.11.1/bin/ninja
meson: enabled parallel building
meson: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8
[1/26] Compiling C object libwacom.so.9.0.0.p/libwacom_libwacom-error.c.o
[2/26] Compiling C object libwacom-list-devices.p/tools_list-devices.c.o
[3/26] Compiling C object list-compatible-styli.p/tools_list-compatible-styli.c.o
[4/26] Compiling C object list-devices.p/tools_list-devices.c.o
[5/26] Compiling C object libwacom-list-local-devices.p/tools_list-local-devices.c.o
../tools/list-local-devices.c: In function 'main':
../tools/list-local-devices.c:234:60: warning: '%s' directive output may be truncated writing between 5 and 2147483645 bytes into a region of size 4085 [-Wformat-truncation=]
  234 |                 snprintf(fname, sizeof(fname), "/dev/input/%s", filename);
      |                                                            ^~
In file included from /nix/store/9pq5j5n2c6hni73q9hm3p3scbsr1ivi2-glibc-2.37-8-dev/include/stdio.h:906,
                 from ../tools/list-local-devices.c:29:
In function 'snprintf',
    inlined from 'main' at ../tools/list-local-devices.c:234:3:
/nix/store/9pq5j5n2c6hni73q9hm3p3scbsr1ivi2-glibc-2.37-8-dev/include/bits/stdio2.h:54:10: note: '__builtin___snprintf_chk' output between 17 and 2147483657 bytes into a destination of size 4096
   54 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   55 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   56 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
[6/26] Compiling C object list-local-devices.p/tools_list-local-devices.c.o
../tools/list-local-devices.c: In function 'main':
../tools/list-local-devices.c:234:60: warning: '%s' directive output may be truncated writing between 5 and 2147483645 bytes into a region of size 4085 [-Wformat-truncation=]
  234 |                 snprintf(fname, sizeof(fname), "/dev/input/%s", filename);
      |                                                            ^~
In file included from /nix/store/9pq5j5n2c6hni73q9hm3p3scbsr1ivi2-glibc-2.37-8-dev/include/stdio.h:906,
                 from ../tools/list-local-devices.c:29:
In function 'snprintf',
    inlined from 'main' at ../tools/list-local-devices.c:234:3:
/nix/store/9pq5j5n2c6hni73q9hm3p3scbsr1ivi2-glibc-2.37-8-dev/include/bits/stdio2.h:54:10: note: '__builtin___snprintf_chk' output between 17 and 2147483657 bytes into a destination of size 4096
   54 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   55 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   56 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
[7/26] Compiling C object test-ltversion.p/test_test-ltversion.c.o
[8/26] Linking target test-ltversion
[9/26] Generating hwdb with a custom command (wrapped by meson to capture output)
[10/26] Compiling C object test-dbverify.p/test_test-dbverify.c.o
[11/26] Compiling C object test-load.p/test_test-load.c.o
[12/26] Compiling C object test-tablet-validity.p/test_test-tablet-validity.c.o
[13/26] Compiling C object test-stylus-validity.p/test_test-stylus-validity.c.o
[14/26] Compiling C object libwacom.so.9.0.0.p/libwacom_libwacom-database.c.o
[15/26] Compiling C object libwacom.so.9.0.0.p/libwacom_libwacom.c.o
[16/26] Linking target libwacom.so.9.0.0
[17/26] Generating symbol file libwacom.so.9.0.0.p/libwacom.so.9.0.0.symbols
[18/26] Linking target list-local-devices
[19/26] Linking target libwacom-list-local-devices
[20/26] Linking target list-devices
[21/26] Linking target list-compatible-styli
[22/26] Linking target libwacom-list-devices
[23/26] Linking target test-dbverify
[24/26] Linking target test-tablet-validity
[25/26] Linking target test-load
[26/26] Linking target test-stylus-validity
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
check flags: -j8 test
[0/1] Running all tests.
[1-7/7] 🌑 libwacom:all / test-ltversion                                0/30s
[K1/7 libwacom:all / files-in-git                         SKIP            0.27s   exit status 77
[2-7/7] 🌒 libwacom:all / test-ltversion                                0/30s
[K2/7 libwacom:all / test-ltversion                       OK              0.04s
[3-7/7] 🌓 libwacom:all / pytest                                        0/30s
[K3/7 libwacom:all+valgrind / test-stylus-validity        OK              0.40s
[4-7/7] 🌔 libwacom:all / pytest                                        0/30s
[K4/7 libwacom:all+valgrind / test-tablet-validity        OK              0.82s
[5-7/7] 🌕 libwacom:all / pytest                                        0/30s
[K5/7 libwacom:all+valgrind / test-load                   OK              0.96s
[6-7/7] 🌖 libwacom:all / pytest                                        0/30s
[K[6-7/7] 🌗 libwacom:all+valgrind / test-dbverify                        0/30s
[K6/7 libwacom:all+valgrind / test-dbverify               OK              1.57s
[7/7] 🌘 libwacom:all / pytest                                          1/30s
[K[7/7] 🌑 libwacom:all / pytest                                          1/30s
[K[7/7] 🌒 libwacom:all / pytest                                          2/30s
[K[7/7] 🌓 libwacom:all / pytest                                          3/30s
[K[7/7] 🌔 libwacom:all / pytest                                          4/30s
[K[7/7] 🌕 libwacom:all / pytest                                          5/30s
[K[7/7] 🌖 libwacom:all / pytest                                          6/30s
[K[7/7] 🌗 libwacom:all / pytest                                          7/30s
[K[7/7] 🌘 libwacom:all / pytest                                          8/30s
[K[7/7] 🌑 libwacom:all / pytest                                          9/30s
[K[7/7] 🌒 libwacom:all / pytest                                         10/30s
[K[7/7] 🌓 libwacom:all / pytest                                         11/30s
[K[7/7] 🌔 libwacom:all / pytest                                         12/30s
[K[7/7] 🌕 libwacom:all / pytest                                         13/30s
[K[7/7] 🌖 libwacom:all / pytest                                         14/30s
[K[7/7] 🌗 libwacom:all / pytest                                         15/30s
[K[7/7] 🌘 libwacom:all / pytest                                         16/30s
[K[7/7] 🌑 libwacom:all / pytest                                         17/30s
[K[7/7] 🌒 libwacom:all / pytest                                         18/30s
[K[7/7] 🌓 libwacom:all / pytest                                         19/30s
[K[7/7] 🌔 libwacom:all / pytest                                         20/30s
[K[7/7] 🌕 libwacom:all / pytest                                         21/30s
[K[7/7] 🌖 libwacom:all / pytest                                         22/30s
[K[7/7] 🌗 libwacom:all / pytest                                         23/30s
[K[7/7] 🌘 libwacom:all / pytest                                         24/30s
[K[7/7] 🌑 libwacom:all / pytest                                         25/30s
[K[7/7] 🌒 libwacom:all / pytest                                         26/30s
[K[7/7] 🌓 libwacom:all / pytest                                         27/30s
[K[7/7] 🌔 libwacom:all / pytest                                         28/30s
[K[7/7] 🌕 libwacom:all / pytest                                         29/30s
[Klibwacom:all / pytest time out (After 30 seconds)
7/7 libwacom:all / pytest                               TIMEOUT        30.10s   killed by signal 15 SIGTERM
>>> MALLOC_PERTURB_=255 MESON_SOURCE_ROOT=/build/source /nix/store/4y6a0girkxyy4kmvsc9cs7kh4z3q9sfy-python3.10-pytest-7.4.0/bin/pytest /build/source
 ✀  
============================= test session starts ==============================
platform linux -- Python 3.10.12, pytest-7.4.0, pluggy-1.2.0
rootdir: /build/source
collected 1869 items

../test/test_data_files.py ............................................. [  2%]
........................................................................ [  6%]
........................................................................ [ 10%]
........................................................................ [ 13%]
........................................................................ [ 17%]
........................................................................ [ 21%]
........................................................................ [ 25%]
........................................................................ [ 29%]
........................................................................ [ 33%]
........................................................................ [ 37%]
........................................................................ [ 40%]
........................................................................ [ 44%]
........................................................................ [ 48%]
........................................................................ [ 52%]
........................................................................ [ 56%]
........................................................................ [ 60%]
........................................................................ [ 64%]
........................................................................ [ 67%]
........................................................................ [ 71%]
........................................................................ [ 75%]
...................................................                      [ 78%]
../test/test_udev_rules.py sssssssssssssssssssssssssssssssssssssssssssss [ 80%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 84%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 88%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 92%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 96%]
ssssss



Summary of Failures:

7/7 libwacom:all / pytest                        TIMEOUT        30.10s   killed by signal 15 SIGTERM

Ok:                 5   
Expected Fail:      0   
Fail:               0   
Unexpected Pass:    0   
Skipped:            1   
Timeout:            1   

Full log written to /build/source/build/meson-logs/testlog.txt
FAILED: meson-internal__test 
/nix/store/i6gzd76y7mwgh2a964vjni8cjpkkaqc5-meson-1.2.0/bin/meson test --no-rebuild --print-errorlogs
ninja: build stopped: subcommand failed.
```
