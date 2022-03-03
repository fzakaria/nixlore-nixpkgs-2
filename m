From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: stop static binaries referencing libs
Date: Thu, 03 Mar 2022 21:57:48 +0000
Message-ID: <156510.c1058532765@nixpkgs.nixlore.dev>
In-Reply-To: <156510@nixpkgs.nixlore.dev>
References: <156510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156510#issuecomment-1058532765
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on another PR that targets `staging` to fix another package, I ran into issues caused by `libcxxabi` failing to build on `aarch64-darwin`.

I did a Git bisect and it seems that this PR is the cause.

Here's the error log:
```console
❯ nix log /nix/store/hwxykk7g5b01617jzrpg2rvysjkx7gqj-libcxxabi-11.1.0.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/hrj6rpsld3j08vjj8xgmnzk3riavcmbw-libcxxabi-11.1.0.src.tar.xz
source root is libcxxabi-11.1.0.src
unpacking source archive /nix/store/1wh48rk0995n9gz1s0z4qswss06x9lvb-libcxx-11.1.0.src.tar.xz
unpacking source archive /nix/store/4izdn2v6inz2wadnc3zad5rryqwdply2-llvm-11.1.0.src.tar.xz
setting SOURCE_DATE_EPOCH to timestamp 1612389070 of file libcxxabi-11.1.0.src/www/spec.html
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/24a06br9jvy87sbanym8hijfq4j2dsqm-no-threads.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 354 (offset -8 lines).
applying patch /nix/store/il3mvxijf7cc9ys09pcblff47ia93kk2-gnu-install-dirs.patch
patching file CMakeLists.txt
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/35ybws999zlqjygp2fwywiq2dijx538m-libcxxabi-11.1.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/35ybws999zlqjygp2fwywiq2dijx538m-libcxxabi-11.1.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/35ybws999zlqjygp2fwywiq2dijx538m-libcxxabi-11.1.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/35ybws999zlqjygp2fwywiq2dijx538m-libcxxabi-11.1.0/share/doc/libcxxabi -DCMAKE_INSTALL_INFODIR=/nix/store/35ybws999zlqjygp2fwywiq2dijx538m-libcxxabi-11.1.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/35ybws999zlqjygp2fwywiq2dijx538m-libcxxabi-11.1.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/vyy72niqjns87lw666g36bia2jja0cdx-libcxxabi-11.1.0-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/vyy72niqjns87lw666g36bia2jja0cdx-libcxxabi-11.1.0-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/35ybws999zlqjygp2fwywiq2dijx538m-libcxxabi-11.1.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/35ybws999zlqjygp2fwywiq2dijx538m-libcxxabi-11.1.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/35ybws999zlqjygp2fwywiq2dijx538m-libcxxabi-11.1.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/91fdzppbir7s766p88l0z40h9wl6v0wp-bootstrap-stage0-clang-wrapper-11.1.0/bin/strip -DCMAKE_RANLIB=/nix/store/06cfb0iw3yn4r8gwiywj2xwmmfn521j7-bootstrap-stage0-clang/bin/ranlib -DCMAKE_AR=/nix/store/06cfb0iw3yn4r8gwiywj2xwmmfn521j7-bootstrap-stage0-clang/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/35ybws999zlqjygp2fwywiq2dijx538m-libcxxabi-11.1.0  
-- The CXX compiler identification is Clang 11.1.0
-- The C compiler identification is Clang 11.1.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - failed
-- Check for working CXX compiler: /nix/store/91fdzppbir7s766p88l0z40h9wl6v0wp-bootstrap-stage0-clang-wrapper-11.1.0/bin/clang++
-- Check for working CXX compiler: /nix/store/91fdzppbir7s766p88l0z40h9wl6v0wp-bootstrap-stage0-clang-wrapper-11.1.0/bin/clang++ - broken
[31mCMake Error at /nix/store/0p3hfdp3q312xlljnabdplk7dspn1f1d-cmake-boot-3.22.2/share/cmake-3.22/Modules/CMakeTestCXXCompiler.cmake:62 (message):
  The C++ compiler

    "/nix/store/91fdzppbir7s766p88l0z40h9wl6v0wp-bootstrap-stage0-clang-wrapper-11.1.0/bin/clang++"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /tmp/nix-build-libcxxabi-11.1.0.drv-0/libcxxabi-11.1.0.src/build/CMakeFiles/CMakeTmp
    
    Run Build Command(s):/nix/store/06cfb0iw3yn4r8gwiywj2xwmmfn521j7-bootstrap-stage0-clang/bin/make -f Makefile cmTC_fed58/fast && /nix/store/06cfb0iw3yn4r8gwiywj2xwmmfn521j7-bootstrap-stage0-clang/bin/make  -f CMakeFiles/cmTC_fed58.dir/build.make CMakeFiles/cmTC_fed58.dir/build
    make[1]: Entering directory '/private/tmp/nix-build-libcxxabi-11.1.0.drv-0/libcxxabi-11.1.0.src/build/CMakeFiles/CMakeTmp'
    Building CXX object CMakeFiles/cmTC_fed58.dir/testCXXCompiler.cxx.o
    /nix/store/91fdzppbir7s766p88l0z40h9wl6v0wp-bootstrap-stage0-clang-wrapper-11.1.0/bin/clang++    -MD -MT CMakeFiles/cmTC_fed58.dir/testCXXCompiler.cxx.o -MF CMakeFiles/cmTC_fed58.dir/testCXXCompiler.cxx.o.d -o CMakeFiles/cmTC_fed58.dir/testCXXCompiler.cxx.o -c /tmp/nix-build-libcxxabi-11.1.0.drv-0/libcxxabi-11.1.0.src/build/CMakeFiles/CMakeTmp/testCXXCompiler.cxx
    clang-11: warning: argument unused during compilation: '-rtlib=compiler-rt' [-Wunused-command-line-argument]
    Linking CXX executable cmTC_fed58
    /nix/store/0p3hfdp3q312xlljnabdplk7dspn1f1d-cmake-boot-3.22.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_fed58.dir/link.txt --verbose=1
    /nix/store/91fdzppbir7s766p88l0z40h9wl6v0wp-bootstrap-stage0-clang-wrapper-11.1.0/bin/clang++ -Wl,-search_paths_first -Wl,-headerpad_max_install_names CMakeFiles/cmTC_fed58.dir/testCXXCompiler.cxx.o -o cmTC_fed58 
    dyld[85006]: Library not loaded: /nix/store/81ln9vsqm3p7j2fdpjnzq5vfgsf8ygpf-openssl-1.1.1m//libssl.1.1.dylib
      Referenced from: /nix/store/wg0sfnh1j1xanzkr3vihr9qgl2pnk7v0-sigtool-0.1.2/bin/codesign
      Reason: tried: '/nix/store/81ln9vsqm3p7j2fdpjnzq5vfgsf8ygpf-openssl-1.1.1m//libssl.1.1.dylib' (no such file), '/usr/local/lib/libssl.1.1.dylib' (no such file), '/usr/lib/libssl.1.1.dylib' (no such file), '/nix/store/81ln9vsqm3p7j2fdpjnzq5vfgsf8ygpf-openssl-1.1.1m/libssl.1.1.dylib' (no such file), '/usr/local/lib/libssl.1.1.dylib' (no such file), '/usr/lib/libssl.1.1.dylib' (no such file)
    /nix/store/rr19fqkl3aqdianfsjykaf31l6q8jdan-post-link-sign-hook: line 2: 85006 Abort trap: 6           CODESIGN_ALLOCATE=codesign_allocate /nix/store/wg0sfnh1j1xanzkr3vihr9qgl2pnk7v0-sigtool-0.1.2/bin/codesign -f -s - "$linkerOutput"
    clang-11: error: linker command failed with exit code 134 (use -v to see invocation)
    make[1]: *** [CMakeFiles/cmTC_fed58.dir/build.make:100: cmTC_fed58] Error 134
    make[1]: Leaving directory '/private/tmp/nix-build-libcxxabi-11.1.0.drv-0/libcxxabi-11.1.0.src/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:127: cmTC_fed58/fast] Error 2
    
    

  

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:25 (project)

[0m
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-libcxxabi-11.1.0.drv-0/libcxxabi-11.1.0.src/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-libcxxabi-11.1.0.drv-0/libcxxabi-11.1.0.src/build/CMakeFiles/CMakeError.log".
```
