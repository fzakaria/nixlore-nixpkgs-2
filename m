From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim-qt-unwrapped is not compiling
Date: Mon, 24 May 2021 12:23:10 +0000
Message-ID: <124198.c847006494@nixpkgs.nixlore.dev>
In-Reply-To: <124198@nixpkgs.nixlore.dev>
References: <124198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124198#issuecomment-847006494
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased, and the problem is still occurring for ft2-clone 1.47 on aarch64

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/0zdqp5dhlnn80bk9iy20jgf66d3waidl-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/j7llb5cskvgrmjzismq2r5y5hfs3bzz1-ft2-clone-1.47/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/j7llb5cskvgrmjzismq2r5y5hfs3bzz1-ft2-clone-1.47/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/j7llb5cskvgrmjzismq2r5y5hfs3bzz1-ft2-clone-1.47/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/j7llb5cskvgrmjzismq2r5y5hfs3bzz1-ft2-clone-1.47/share/doc/ft2-clone -DCMAKE_INSTALL_INFODIR=/nix/store/j7llb5cskvgrmjzismq2r5y5hfs3bzz1-ft2-clone-1.47/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/j7llb5cskvgrmjzismq2r5y5hfs3bzz1-ft2-clone-1.47/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/j7llb5cskvgrmjzismq2r5y5hfs3bzz1-ft2-clone-1.47/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/j7llb5cskvgrmjzismq2r5y5hfs3bzz1-ft2-clone-1.47/include -DCMAKE_INSTALL_SBINDIR=/nix/store/j7llb5cskvgrmjzismq2r5y5hfs3bzz1-ft2-clone-1.47/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/j7llb5cskvgrmjzismq2r5y5hfs3bzz1-ft2-clone-1.47/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/j7llb5cskvgrmjzismq2r5y5hfs3bzz1-ft2-clone-1.47/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/vlhkqnrml6gcl2f5yndgwpcqwxa177px-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/vlhkqnrml6gcl2f5yndgwpcqwxa177px-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/vlhkqnrml6gcl2f5yndgwpcqwxa177px-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/j7llb5cskvgrmjzismq2r5y5hfs3bzz1-ft2-clone-1.47  
-- The C compiler identification is GNU 9.3.0
-- The CXX compiler identification is GNU 9.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - failed
-- Check for working C compiler: /nix/store/vqrgfhnzspbhraalbmwfj6z6zn58d1vw-gcc-wrapper-9.3.0/bin/gcc
-- Check for working C compiler: /nix/store/vqrgfhnzspbhraalbmwfj6z6zn58d1vw-gcc-wrapper-9.3.0/bin/gcc - broken
CMake Error at /nix/store/c1mciv1h6vs3b9wp6gwgbj1xr09jjbgc-cmake-3.19.7/share/cmake-3.19/Modules/CMakeTestCCompiler.cmake:66 (message):
  The C compiler

    "/nix/store/vqrgfhnzspbhraalbmwfj6z6zn58d1vw-gcc-wrapper-9.3.0/bin/gcc"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /build/source/build/CMakeFiles/CMakeTmp
    
    Run Build Command(s):/nix/store/l81kf4hsh6pjfrk6hwwd4a1mcyksdb7f-gnumake-4.3/bin/make cmTC_12e73/fast && /nix/store/l81kf4hsh6pjfrk6hwwd4a1mcyksdb7f-gnumake-4.3/bin/make  -f CMakeFiles/cmTC_12e73.dir/build.make CMakeFiles/cmTC_12e73.dir/build
    make[1]: Entering directory '/build/source/build/CMakeFiles/CMakeTmp'
    make[1]: /bin/sh: No such file or directory
    make[1]: *** [CMakeFiles/cmTC_12e73.dir/build.make:84: CMakeFiles/cmTC_12e73.dir/testCCompiler.c.o] Error 127
    make[1]: Leaving directory '/build/source/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:140: cmTC_12e73/fast] Error 2
    
    

  

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:3 (project)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
```
