From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sysdig can't be compiled using clangStdenv
Date: Sat, 07 May 2022 21:21:56 +0000
Message-ID: <171994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171994
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[`programs.sysdig.enable`](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=programs.sysdig.enable) fails to build when [`boot.kernelPackages`](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=kernelpackages) are compiled using [`clangStdenv`](https://nixos.wiki/wiki/Linux_kernel#Compiling_Linux_with_clang)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure kernel packages to be build using `clangStdenv`
2. Enable `programs.sysdig.enable`
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/g2zh1sffvs0dx08bd1p571p3236y0zy0-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/mj6p9ilmwnj81g4wf6gymrkr2lm5hwiq-sysdig-0.28.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/mj6p9ilmwnj81g4wf6gymrkr2lm5hwiq-sysdig-0.28.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/mj6p9ilmwnj81g4wf6gymrkr2lm5hwiq-sysdig-0.28.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/mj6p9ilmwnj81g4wf6gymrkr2lm5hwiq-sysdig-0.28.0/share/doc/sysdig -DCMAKE_INSTALL_INFODIR=/nix/store/mj6p9ilmwnj81g4wf6gymrkr2lm5hwiq-sysdig-0.28.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/mj6p9ilmwnj81g4wf6gymrkr2lm5hwiq-sysdig-0.28.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/mj6p9ilmwnj81g4wf6gymrkr2lm5hwiq-sysdig-0.28.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/mj6p9ilmwnj81g4wf6gymrkr2lm5hwiq-sysdig-0.28.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/mj6p9ilmwnj81g4wf6gymrkr2lm5hwiq-sysdig-0.28.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/mj6p9ilmwnj81g4wf6gymrkr2lm5hwiq-sysdig-0.28.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/mj6p9ilmwnj81g4wf6gymrkr2lm5hwiq-sysdig-0.28.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/n52z3b82d7fc1jg33ww183gvkmggsq8y-clang-wrapper-14.0.1/bin/strip -DCMAKE_RANLIB=/nix/store/vzsqcldzq3y8cwj0mr8pbc6x9w1jmfj1-binutils-2.38/bin/ranlib -DCMAKE_AR=/nix/store/vzsqcldzq3y8cwj0mr8pbc6x9w1jmfj1-binutils-2.38/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/mj6p9ilmwnj81g4wf6gymrkr2lm5hwiq-sysdig-0.28.0 -DUSE_BUNDLED_DEPS=OFF -DSYSDIG_VERSION=0.28.0 -DCREATE_TEST_TARGETS=OFF -DFALCOSECURITY_LIBS_SOURCE_DIR=/build/libs -DCMAKE_EXE_LINKER_FLAGS=-ltbb -lcurl -labsl_synchronization
CMake Deprecation Warning at CMakeLists.txt:36 (cmake_minimum_required):
  Compatibility with CMake < 2.8.12 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.


-- The C compiler identification is Clang 14.0.1
-- The CXX compiler identification is Clang 14.0.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/n52z3b82d7fc1jg33ww183gvkmggsq8y-clang-wrapper-14.0.1/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/n52z3b82d7fc1jg33ww183gvkmggsq8y-clang-wrapper-14.0.1/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Using local falcosecurity/libs in '/build/libs'
-- Looking for strlcpy
-- Looking for strlcpy - not found
-- No strlcpy found, will use local definition
-- Found zlib: include: /nix/store/knii1xbbipchia5jfhwb12028028rb1y-zlib-1.2.12-dev/include, lib: /nix/store/vybkpg9gqy10d8pm17wz6x1ljrcsfn5d-zlib-1.2.12/lib/libz.so
-- Looking for sys/mkdev.h
-- Looking for sys/mkdev.h - not found
-- Looking for sys/sysmacros.h
-- Looking for sys/sysmacros.h - found
-- Found tbb: include: /nix/store/la1vrqmb0ybg3438jjg02c0gm26091q7-tbb-2020.3/include/tbb, lib: /nix/store/la1vrqmb0ybg3438jjg02c0gm26091q7-tbb-2020.3/lib/libtbb.so
-- Found b64: include: /nix/store/slr539bs458z701gl8b99lyy64axyqak-libb64-2.0.0.1/include, lib: /nix/store/slr539bs458z701gl8b99lyy64axyqak-libb64-2.0.0.1/lib/libb64.a
-- Found jq: include: /nix/store/rkhqg65fk7ixjfd01ccxl55rvl9fn66i-jq-1.6-dev/include, lib: /nix/store/p01wbh4vlxf49anlpjhkbn8cy2z6vg58-jq-1.6-lib/lib/libjq.so
-- Found OpenSSL: /nix/store/f9wcbjvblijr9kba6y4107790rwwyzc1-openssl-1.1.1n/lib/libcrypto.so (found version "1.1.1n")  
-- Found OpenSSL: include: /nix/store/9vyx7fx9m0d143hs88kpwjx4rshsi7zw-openssl-1.1.1n-dev/include, lib: /nix/store/f9wcbjvblijr9kba6y4107790rwwyzc1-openssl-1.1.1n/lib/libssl.so;/nix/store/f9wcbjvblijr9kba6y4107790rwwyzc1-openssl-1.1.1n/lib/libcrypto.so
-- Found CURL: /nix/store/78pkmx0k2yxhdif3364rd0py0wnh7dpa-curl-7.82.0/lib/libcurl.so (found version "7.82.0")  
-- Found CURL: include: /nix/store/p4ndl7xwpln4s8vfd5j1sdy353ncd6pb-curl-7.82.0-dev/include, lib: /nix/store/78pkmx0k2yxhdif3364rd0py0wnh7dpa-curl-7.82.0/lib/libcurl.so
-- Found jsoncpp: include: /nix/store/vhm54k8fk3frrc7ayhk785b5cc0cwxgd-jsoncpp-1.9.4-dev/include, lib: /nix/store/c59x8s1r9l710s2n1yabv8v80vyj4n3r-jsoncpp-1.9.4/lib/libjsoncpp.so
-- Found c-ares: include: /nix/store/a1m0c2glmd0w85111axk9h9j1mxwaygc-c-ares-1.18.1/include, lib: /nix/store/a1m0c2glmd0w85111axk9h9j1mxwaygc-c-ares-1.18.1/lib/libcares.so
-- Using jsoncpp: include: /nix/store/vhm54k8fk3frrc7ayhk785b5cc0cwxgd-jsoncpp-1.9.4-dev/include, lib: /nix/store/c59x8s1r9l710s2n1yabv8v80vyj4n3r-jsoncpp-1.9.4/lib/libjsoncpp.so
-- Found LuaJIT: include: /nix/store/x3jcw24xvwv44ird67xyibldn5a5gnag-luajit-2.1.0-2022-04-05/include, lib: /nix/store/x3jcw24xvwv44ird67xyibldn5a5gnag-luajit-2.1.0-2022-04-05/lib/libluajit-5.1.so
-- Found ZLIB: /nix/store/vybkpg9gqy10d8pm17wz6x1ljrcsfn5d-zlib-1.2.12/lib/libz.so (found version "1.2.12") 
-- Found Protobuf: /nix/store/ixbqqshsb6k3kfxr156jic8gj03x1r4s-protobuf-3.19.3/lib/libprotobuf.so (found version "3.19.3") 
-- Could NOT find c-ares (missing: c-ares_DIR)
-- Found c-ares: /nix/store/a1m0c2glmd0w85111axk9h9j1mxwaygc-c-ares-1.18.1/include (found version "1.18.1") 
-- Found Threads: TRUE  
-- Found PkgConfig: /nix/store/9cphn2hvpjb1sfglqgmn4mxd8ilqa2kz-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2") 
-- Found RE2 via pkg-config.
-- Using gRPC 1.45.2
-- Found protobuf: compiler: /nix/store/ixbqqshsb6k3kfxr156jic8gj03x1r4s-protobuf-3.19.3/bin/protoc, include: /nix/store/ixbqqshsb6k3kfxr156jic8gj03x1r4s-protobuf-3.19.3/include, lib: /nix/store/ixbqqshsb6k3kfxr156jic8gj03x1r4s-protobuf-3.19.3/lib/libprotobuf.so
-- Looking for cbreak in /nix/store/6zk45l0g8fri5q3hdvw0vwrw0cs34snc-ncurses-6.3/lib/libncurses.so
-- Looking for cbreak in /nix/store/6zk45l0g8fri5q3hdvw0vwrw0cs34snc-ncurses-6.3/lib/libncurses.so - found
-- Looking for nodelay in /nix/store/6zk45l0g8fri5q3hdvw0vwrw0cs34snc-ncurses-6.3/lib/libncurses.so
-- Looking for nodelay in /nix/store/6zk45l0g8fri5q3hdvw0vwrw0cs34snc-ncurses-6.3/lib/libncurses.so - found
-- Found Curses: /nix/store/6zk45l0g8fri5q3hdvw0vwrw0cs34snc-ncurses-6.3/lib/libncurses.so  
-- Found ncurses: include: /nix/store/01qrnjnd4iiagrjl308305g9ghghbswr-ncurses-6.3-dev/include, lib: /nix/store/6zk45l0g8fri5q3hdvw0vwrw0cs34snc-ncurses-6.3/lib/libncurses.so;/nix/store/6zk45l0g8fri5q3hdvw0vwrw0cs34snc-ncurses-6.3/lib/libform.so
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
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


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j3 -l3 SHELL=/nix/store/s7r5cnjj4zy41g2nql3vf2ivr09wfm5p-bash-5.1-p16/bin/bash
[  1%] Building C object libscap/CMakeFiles/scap.dir/scap.c.o
[  1%] Building C object libscap/CMakeFiles/scap.dir/scap_event.c.o
[  2%] Building C object libscap/CMakeFiles/scap.dir/scap_fds.c.o
[  3%] Building C object libscap/CMakeFiles/scap.dir/scap_iflist.c.o
[  4%] Building C object libscap/CMakeFiles/scap.dir/scap_savefile.c.o
[  4%] Building C object libscap/CMakeFiles/scap.dir/scap_procs.c.o
warning: the compiler differs from the one used to build the kernel
  The kernel was built by: clang version 14.0.1
  You are using:           gcc (GCC) 11.2.0
[  5%] Building C object libscap/CMakeFiles/scap.dir/scap_userlist.c.o
gcc: error: unrecognized command-line option '-Qunused-arguments'
gcc: error: unrecognized command-line option '-mretpoline-external-thunk'
gcc: error: unrecognized command-line option '-mno-global-merge'
gcc: error: unrecognized command-line option '-Qunused-arguments'
gcc: error: unrecognized command-line option '-ftrivial-auto-var-init=zero'
make[5]: *** [/nix/store/l84k6w0w6wjbpq9a56g0nsv1gsq8hmfp-linux-5.17.5-dev/lib/modules/5.17.5/source/scripts/Makefile.build:288: /build/source/build/driver/src/main.o] Error 1
make[5]: *** Waiting for unfinished jobs....
[  6%] Building C object libscap/CMakeFiles/scap.dir/syscall_info_table.c.o
gcc: error: unrecognized command-line option '-mretpoline-external-thunk'
gcc: error: unrecognized command-line option '-mno-global-merge'
gcc: error: unrecognized command-line option '-ftrivial-auto-var-init=zero'
make[5]: *** [/nix/store/l84k6w0w6wjbpq9a56g0nsv1gsq8hmfp-linux-5.17.5-dev/lib/modules/5.17.5/source/scripts/Makefile.build:288: /build/source/build/driver/src/dynamic_params_table.o] Error 1
make[4]: *** [/nix/store/l84k6w0w6wjbpq9a56g0nsv1gsq8hmfp-linux-5.17.5-dev/lib/modules/5.17.5/source/Makefile:1831: /build/source/build/driver/src] Error 2
make[3]: *** [Makefile:16: all] Error 2
make[2]: *** [driver/CMakeFiles/driver.dir/build.make:70: driver/CMakeFiles/driver] Error 2
make[1]: *** [CMakeFiles/Makefile2:285: driver/CMakeFiles/driver.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  7%] Building C object libscap/CMakeFiles/scap.dir/build/libs/driver/dynamic_params_table.c.o
[  7%] Building C object libscap/CMakeFiles/scap.dir/build/libs/driver/event_table.c.o
[  8%] Building C object libscap/CMakeFiles/scap.dir/build/libs/driver/flags_table.c.o
[  9%] Building C object libscap/CMakeFiles/scap.dir/scap_udig.c.o
[ 10%] Building C object libscap/CMakeFiles/scap.dir/scap_bpf.c.o
[ 11%] Building C object libscap/CMakeFiles/scap.dir/build/libs/driver/syscall_table.c.o
[ 11%] Building C object libscap/CMakeFiles/scap.dir/build/libs/driver/fillers_table.c.o
/build/libs/userspace/libscap/scap_bpf.c:1273:28: warning: taking address of packed member 'boot_time' of class or structure 'sysdig_bpf_settings' may result in an unaligned pointer value [-Waddress-of-packed-member]
        if(set_boot_time(handle, &settings.boot_time) != SCAP_SUCCESS)
                                  ^~~~~~~~~~~~~~~~~~
1 warning generated.
[ 12%] Linking C static library libscap.a
[ 12%] Built target scap
make: *** [Makefile:156: all] Error 2
```
### Expected behavior
Should compile `sysdig` using same compiler as kernel

### Notify maintainers
@7c6f434c

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5, NixOS, 22.05 (Quokka), 22.05.20220505.c777cdf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220506_059ae7f`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171994
