From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Sat, 19 Mar 2022 14:14:47 +0000
Message-ID: <147658.c1073017788@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-1073017788
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this breaks the neovim development flake. neovim and treesitter are C libraries, why do we need this ? maybe it's those treesitter libraries that are wrongly packaged out of nixpkgs and need fixing instead of adding hacks on a fine setup.
```
❯ nix develop github:neovim/neovim?dir=contrib
zsh: no matches found: github:neovim/neovim?dir=contrib
~ via 🌙 
❯ nix develop 'github:neovim/neovim?dir=contrib'
~ via 🌙 v2.1.0-beta3 via ❄️  IMPURE (neovim-unwrapped-master) 
(ins)➜ cd /tmp
/tmp via ❄️  IMPURE (neovim-unwrapped-master) took 6s 
(ins)➜ genericBuild 
unpacking sources
unpacking source archive /nix/store/3xighsn2nfnfw25parnd185pjqzl0rfv-6cjpi4i3rzq7m6wk1d2pygsj5yvhgmz0-source
source root is 6cjpi4i3rzq7m6wk1d2pygsj5yvhgmz0-source
patching sources
applying patch /nix/store/jnp9n2x9cdvl47da3656illrd3p2qvb5-system_rplugin_manifest.patch
patching file runtime/autoload/remote/host.vim
patching file runtime/plugin/rplugin.vim
configuring
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Debug -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_LOCALEDIR=/home/teto/outputs/out/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/home/teto/outputs/out/libexec -DCMAKE_INSTALL_LIBDIR=/home/teto/outputs/out/lib -DCMAKE_INSTALL_DOCDIR=/home/teto/outputs/out/share/doc/nvim -DCMAKE_INSTALL_INFODIR=/home/teto/outputs/out/share/info -DCMAKE_INSTALL_MANDIR=/home/teto/outputs/out/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/home/teto/outputs/out/include -DCMAKE_INSTALL_INCLUDEDIR=/home/teto/outputs/out/include -DCMAKE_INSTALL_SBINDIR=/home/teto/outputs/out/sbin -DCMAKE_INSTALL_BINDIR=/home/teto/outputs/out/bin -DCMAKE_INSTALL_NAME_DIR=/home/teto/outputs/out/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/0sk7aa616ihk43r8fmc770s5vr9nqwij-clang-wrapper-13.0.0/bin/strip -DCMAKE_RANLIB=/nix/store/sga0l55gm9nlwglk79lmihwb2bpv597j-binutils-2.35.2/bin/ranlib -DCMAKE_AR=/nix/store/sga0l55gm9nlwglk79lmihwb2bpv597j-binutils-2.35.2/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/home/teto/outputs/out -DGPERF_PRG=/nix/store/rga8zbmp395bivj1grldyf34ldkz1h7n-gperf-3.1/bin/gperf -DLUA_PRG=/nix/store/5c944aj1mx7hd45grcjaav7c336y1gag-luajit-2.1.0-2021-10-27-env/bin/lua -DLIBLUV_LIBRARY=/nix/store/cpabffwymllgblxps2ba1zwv6c8jjkq6-luajit-2.1.0-2021-10-27-luv-1.42.0-0/lib/lua/5.1/luv.so -DUSE_BUNDLED=OFF -DBUSTED_PRG=/nix/store/5c944aj1mx7hd45grcjaav7c336y1gag-luajit-2.1.0-2021-10-27-env/bin/busted -DMIN_LOG_LEVEL=0 -DLUACHECK_PRG=/nix/store/agvrjjqj3x378w45diaf2i7rf66j0z4c-lua5.2-luacheck-0.25.0-1/bin/luacheck -DMIN_LOG_LEVEL=0 -DENABLE_LTO=OFF -DCLANG_ASAN_UBSAN=ON 
-- The C compiler identification is Clang 13.0.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - failed
-- Check for working C compiler: /nix/store/0sk7aa616ihk43r8fmc770s5vr9nqwij-clang-wrapper-13.0.0/bin/clang
-- Check for working C compiler: /nix/store/0sk7aa616ihk43r8fmc770s5vr9nqwij-clang-wrapper-13.0.0/bin/clang - broken
CMake Error at /nix/store/sgsvy949kd2sr2vsxcffz5jkv855rmib-cmake-3.22.2/share/cmake-3.22/Modules/CMakeTestCCompiler.cmake:69 (message):
  The C compiler

    "/nix/store/0sk7aa616ihk43r8fmc770s5vr9nqwij-clang-wrapper-13.0.0/bin/clang"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /tmp/6cjpi4i3rzq7m6wk1d2pygsj5yvhgmz0-source/build/CMakeFiles/CMakeTmp
    
    Run Build Command(s):/nix/store/is8wg3j77z9ndpsvkm85sfbrlvvqd66l-gnumake-4.3/bin/make -f Makefile cmTC_f2c62/fast && /nix/store/is8wg3j77z9ndpsvkm85sfbrlvvqd66l-gnumake-4.3/bin/make  -f CMakeFiles/cmTC_f2c62.dir/build.make CMakeFiles/cmTC_f2c62.dir/build
    make[1]: Entering directory '/tmp/6cjpi4i3rzq7m6wk1d2pygsj5yvhgmz0-source/build/CMakeFiles/CMakeTmp'
    Building C object CMakeFiles/cmTC_f2c62.dir/testCCompiler.c.o
    /nix/store/0sk7aa616ihk43r8fmc770s5vr9nqwij-clang-wrapper-13.0.0/bin/clang    -MD -MT CMakeFiles/cmTC_f2c62.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_f2c62.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_f2c62.dir/testCCompiler.c.o -c /tmp/6cjpi4i3rzq7m6wk1d2pygsj5yvhgmz0-source/build/CMakeFiles/CMakeTmp/testCCompiler.c
    Linking C executable cmTC_f2c62
    /nix/store/sgsvy949kd2sr2vsxcffz5jkv855rmib-cmake-3.22.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_f2c62.dir/link.txt --verbose=1
    /nix/store/0sk7aa616ihk43r8fmc770s5vr9nqwij-clang-wrapper-13.0.0/bin/clang CMakeFiles/cmTC_f2c62.dir/testCCompiler.c.o -o cmTC_f2c62 
    /nix/store/sga0l55gm9nlwglk79lmihwb2bpv597j-binutils-2.35.2/bin/ld: cannot find -lc++
    clang-13: error: linker command failed with exit code 1 (use -v to see invocation)
    make[1]: *** [CMakeFiles/cmTC_f2c62.dir/build.make:100: cmTC_f2c62] Error 1
    make[1]: Leaving directory '/tmp/6cjpi4i3rzq7m6wk1d2pygsj5yvhgmz0-source/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:127: cmTC_f2c62/fast] Error 2
    
    

  

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:7 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/6cjpi4i3rzq7m6wk1d2pygsj5yvhgmz0-source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/6cjpi4i3rzq7m6wk1d2pygsj5yvhgmz0-source/build/CMakeFiles/CMakeError.log".
cmake: enabled parallel building
building
```
