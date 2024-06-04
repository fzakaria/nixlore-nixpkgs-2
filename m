From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box86: init at 0.2.6
Date: Tue, 04 Jun 2024 03:26:30 +0000
Message-ID: <174113.c2146505344@nixpkgs.nixlore.dev>
In-Reply-To: <174113@nixpkgs.nixlore.dev>
References: <174113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174113#issuecomment-2146505344
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm not super proficient in nixOS, and I'm still wrapping my head around box86 and box64, but I'm interested in seeing this work

I only have a `aarch64-linux` server and a `x86_64` PC, not a `armv7l-linux` machine.
I only managed to build this for my `x86_64` PC by changing `stdenv` to `gccMultiStdenv`, otherwise I'd get this error:
```nix
CMake Error at /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/share/cmake-3.29/Modules/CMakeTestCCompiler.cmake:67 (message):
  The C compiler

    "/nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/gcc"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-pLy4Zu'
    
    Run Build Command(s): /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/bin/cmake -E env VERBOSE=1 /nix/store/cdzpn0rdq810aknww3w9fy3wmw9ixr66-gnumake-4.4.1/bin/make -f Makefile cmTC_a699d/fast
    /nix/store/cdzpn0rdq810aknww3w9fy3wmw9ixr66-gnumake-4.4.1/bin/make  -f CMakeFiles/cmTC_a699d.dir/build.make CMakeFiles/cmTC_a699d.dir/build
    make[1]: Entering directory '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-pLy4Zu'
    Building C object CMakeFiles/cmTC_a699d.dir/testCCompiler.c.o
    /nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/gcc   "-m32"  -o CMakeFiles/cmTC_a699d.dir/testCCompiler.c.o -c /build/source/build/CMakeFiles/CMakeScratch/TryCompile-pLy4Zu/testCCompiler.c
    Linking C executable cmTC_a699d
    /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_a699d.dir/link.txt --verbose=1
    /nix/store/9bv7dcvmfcjnmg5mnqwqlq2wxfn8d7yi-gcc-wrapper-13.2.0/bin/gcc "-m32"  CMakeFiles/cmTC_a699d.dir/testCCompiler.c.o -o cmTC_a699d
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: skipping incompatible /nix/store/14c6s4xzhy14i2b05s00rjns2j93gzz4-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/libgcc.a when searching for -lgcc
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: skipping incompatible /nix/store/14c6s4xzhy14i2b05s00rjns2j93gzz4-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/libgcc.a when searching for -lgcc
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: cannot find -lgcc: No such file or directory
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: skipping incompatible /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: skipping incompatible /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: skipping incompatible /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: skipping incompatible /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: cannot find libgcc_s.so.1: No such file or directory
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: skipping incompatible /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: skipping incompatible /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: skipping incompatible /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: skipping incompatible /nix/store/14c6s4xzhy14i2b05s00rjns2j93gzz4-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/libgcc.a when searching for -lgcc
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: skipping incompatible /nix/store/14c6s4xzhy14i2b05s00rjns2j93gzz4-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/libgcc.a when searching for -lgcc
    /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: cannot find -lgcc: No such file or directory
    collect2: error: ld returned 1 exit status
    make[1]: *** [CMakeFiles/cmTC_a699d.dir/build.make:99: cmTC_a699d] Error 1
    make[1]: Leaving directory '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-pLy4Zu'
    make: *** [Makefile:127: cmTC_a699d/fast] Error 2
    
    

  

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:92 (project)


-- Configuring incomplete, errors occurred!
```
As far as I understand it should only prove useful in arm, for it to compile in my `aarch64-linux` I had to use:
```nix
let
  crossPkgs = pkgsCross.armv7l-hf-multiplatform;
in
crossPkgs.stdenv.mkDerivation rec {
[...]
  cmakeFlags = [
    "-DNOGIT=1"
    "-DARM_DYNAREC=ON"
  ];
[...]
```
and it compiled, if I only used `stdenv` without `crossPkgs` I'd get this error:
```nix
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_CXX_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j4 SHELL=/nix/store/1fzg4cl3k2n9yq80vg6y1vcmvx3qm682-bash-5.2p26/bin/bash
[  0%] Building C object CMakeFiles/test_interpreter.dir/src/emu/x86run.c.o
[  0%] Building C object CMakeFiles/interpreter.dir/src/emu/x86run.c.o
gcc: error: unrecognized command-line option '-marm'
[  0%] Building C object CMakeFiles/dynarec_arm.dir/src/dynarec/dynablock.c.o
[  0%] Built target WRAPPERS
make[2]: *** [CMakeFiles/test_interpreter.dir/build.make:76: CMakeFiles/test_interpreter.dir/src/emu/x86run.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:284: CMakeFiles/test_interpreter.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
gcc: error: unrecognized command-line option '-marm'
make[2]: *** [CMakeFiles/dynarec_arm.dir/build.make:76: CMakeFiles/dynarec_arm.dir/src/dynarec/dynablock.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[  0%] Building C object CMakeFiles/dynarec_arm.dir/src/dynarec/dynarec_arm.c.o
gcc: error: unrecognized command-line option '-marm'
make[2]: *** [CMakeFiles/interpreter.dir/build.make:76: CMakeFiles/interpreter.dir/src/emu/x86run.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[  0%] Building C object CMakeFiles/interpreter.dir/src/emu/x86run64.c.o
[  0%] Building C object CMakeFiles/interpreter.dir/src/emu/x86run0f.c.o
gcc: error: unrecognized command-line option '-marm'
make[2]: *** [CMakeFiles/dynarec_arm.dir/build.make:90: CMakeFiles/dynarec_arm.dir/src/dynarec/dynarec_arm.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:154: CMakeFiles/dynarec_arm.dir/all] Error 2
gcc: error: unrecognized command-line option '-marm'
make[2]: *** [CMakeFiles/interpreter.dir/build.make:104: CMakeFiles/interpreter.dir/src/emu/x86run64.c.o] Error 1
gcc: error: unrecognized command-line option '-marm'
make[2]: *** [CMakeFiles/interpreter.dir/build.make:90: CMakeFiles/interpreter.dir/src/emu/x86run0f.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:341: CMakeFiles/interpreter.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```
Using `gccMultiStdenv` doesn't seem to work on aarch64
```nix
error: Multilib gcc-wrapper-13.2.0 not supported for ‘aarch64-linux’
```
I'm worried this might be the wrong approach as the discussion seems to imply I'd need a `armv7l-linux` machine or emulation, maybe it's grabbing some pre-built stuff from one of my [substituters](https://github.com/Yeshey/nixOS-Config/blob/main/modules/nixos/mySystem/default.nix)? But it is able to run all the programs @davidak could run with box64 [here](https://github.com/ptitSeb/box64/issues/311), and fail a lot of the same ones:
```sh
# in x86 PC
> nix build -f "<nixpkgs>" --argstr system "i686-linux" coreutils
> ll
total 1
lrwxrwxrwx 1 root root 57 jun  4 03:52 result -> /nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5
> nix copy --to ssh://root@10.0.10.238 /nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5

# in aarch64 server
# what works
[yeshey@nixos-skyloft:~]$ box86 /nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5/bin/echo test
Box86 with Dynarec v0.3.6 nogit built on Jan  1 1980 00:00:00
Error initializing native libgmp.so.10 (last dlerror is libgmp.so.10: cannot open shared object file: No such file or directory)
test

[yeshey@nixos-skyloft:~]$ box86 /nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5/bin/uname -a
Box86 with Dynarec v0.3.6 nogit built on Jan  1 1980 00:00:00
Error initializing native libgmp.so.10 (last dlerror is libgmp.so.10: cannot open shared object file: No such file or directory)
Linux nixos-skyloft 6.6.32 #1-NixOS SMP Sat May 25 14:22:56 UTC 2024 i686 GNU/Linux

[yeshey@nixos-skyloft:~]$ uname -a
Linux nixos-skyloft 6.6.32 #1-NixOS SMP Sat May 25 14:22:56 UTC 2024 aarch64 GNU/Linux

[yeshey@nixos-skyloft:~]$ box86 /nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5/bin/whoami
Box86 with Dynarec v0.3.6 nogit built on Jan  1 1980 00:00:00
Error initializing native libgmp.so.10 (last dlerror is libgmp.so.10: cannot open shared object file: No such file or directory)
yeshey

# what doesnt work

[yeshey@nixos-skyloft:~]$ box86 /nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5/bin/uptime
Box86 with Dynarec v0.3.6 nogit built on Jan  1 1980 00:00:00
Error initializing native libgmp.so.10 (last dlerror is libgmp.so.10: cannot open shared object file: No such file or directory)
Error: PltResolver: Symbol utmpxname(ver 4: utmpxname@GLIBC_2.1) not found, cannot apply R_386_JMP_SLOT 0x81c6c54 (0x804db26) in /nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5/bin/coreutils

[yeshey@nixos-skyloft:~]$ box86 /nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5/bin/who
Box86 with Dynarec v0.3.6 nogit built on Jan  1 1980 00:00:00
Error initializing native libgmp.so.10 (last dlerror is libgmp.so.10: cannot open shared object file: No such file or directory)
Error: PltResolver: Symbol utmpxname(ver 4: utmpxname@GLIBC_2.1) not found, cannot apply R_386_JMP_SLOT 0x81c6c54 (0x804db26) in /nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5/bin/coreutils

[yeshey@nixos-skyloft:~]$ box86 /nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5/bin/mktemp
Box86 with Dynarec v0.3.6 nogit built on Jan  1 1980 00:00:00
Error initializing native libgmp.so.10 (last dlerror is libgmp.so.10: cannot open shared object file: No such file or directory)
Error: PltResolver: Symbol __mempcpy_chk(ver 7: __mempcpy_chk@GLIBC_2.3.4) not found, cannot apply R_386_JMP_SLOT 0x81c69f4 (0x804d1a6) in /nix/store/dm0wz420s9n1nbp3731y9iqya0zswyy8-coreutils-9.5/bin/coreutils
```
I also tried to run `vectoroids` but couldn't
```nix
> nix build -f "<nixpkgs>" --argstr system "i686-linux" vectoroids
> ll
total 1
lrwxrwxrwx 1 root root 60 jun  4 04:16 result -> /nix/store/v6d358nsnd16xf9hshvmq2pgn4frayyv-vectoroids-1.1.0
> nix copy --to ssh://root@10.0.10.238 /nix/store/v6d358nsnd16xf9hshvmq2pgn4frayyv-vectoroids-1.1.0
```
in the server, connecting with freerdp to get a Graphical Interface:
![image](https://github.com/NixOS/nixpkgs/assets/41551785/5c2ebc28-9101-4baf-8bc2-02f6f91d30e2)

I've also changed to using version 0.3.6 of box86 for my tests.
I'll be trying to see if I need to make a chroot or some other way to get it to work, they have a list of libraries wrapped or not in [here](https://box86.org/2022/02/box86-box64-are-easy-to-use/), I will report back if I find out anything.
