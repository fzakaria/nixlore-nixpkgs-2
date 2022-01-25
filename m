From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add ldflag for treesitter plugins requiring libstdc++
Date: Tue, 25 Jan 2022 15:28:08 +0000
Message-ID: <155688.c1021306868@nixpkgs.nixlore.dev>
In-Reply-To: <155688@nixpkgs.nixlore.dev>
References: <155688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155688#issuecomment-1021306868
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke the build on darwin (see https://hydra.nixos.org/build/165247176), should this flag be removed on that system?

Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wsv1a3dn034cmyykig8xmip2h5zwaqb7-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/jnp9n2x9cdvl47da3656illrd3p2qvb5-system_rplugin_manifest.patch
patching file runtime/autoload/remote/host.vim
patching file runtime/plugin/rplugin.vim
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/dhbv5w5hm3j6zgsw8yv4wgpfdfnkgmhf-neovim-unwrapped-0.6.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/dhbv5w5hm3j6zgsw8yv4wgpfdfnkgmhf-neovim-unwrapped-0.6.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/dhbv5w5hm3j6zgsw8yv4wgpfdfnkgmhf-neovim-unwrapped-0.6.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/dhbv5w5hm3j6zgsw8yv4wgpfdfnkgmhf-neovim-unwrapped-0.6.1/share/doc/nvim -DCMAKE_INSTALL_INFODIR=/nix/store/dhbv5w5hm3j6zgsw8yv4wgpfdfnkgmhf-neovim-unwrapped-0.6.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/dhbv5w5hm3j6zgsw8yv4wgpfdfnkgmhf-neovim-unwrapped-0.6.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/dhbv5w5hm3j6zgsw8yv4wgpfdfnkgmhf-neovim-unwrapped-0.6.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/dhbv5w5hm3j6zgsw8yv4wgpfdfnkgmhf-neovim-unwrapped-0.6.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/dhbv5w5hm3j6zgsw8yv4wgpfdfnkgmhf-neovim-unwrapped-0.6.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/dhbv5w5hm3j6zgsw8yv4wgpfdfnkgmhf-neovim-unwrapped-0.6.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/dhbv5w5hm3j6zgsw8yv4wgpfdfnkgmhf-neovim-unwrapped-0.6.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/3ap3mhd6zg3byiqqqyqbhr8phbwxca01-clang-wrapper-11.1.0/bin/strip -DCMAKE_RANLIB=/nix/store/nf1fzw7xingi0avxg77mim6bz5nm3xl4-cctools-binutils-darwin-949.0.1/bin/ranlib -DCMAKE_AR=/nix/store/nf1fzw7xingi0avxg77mim6bz5nm3xl4-cctools-binutils-darwin-949.0.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/dhbv5w5hm3j6zgsw8yv4wgpfdfnkgmhf-neovim-unwrapped-0.6.1 -DGPERF_PRG=/nix/store/xjkwy0l6yi8wn58a8fmzgcvcy6714qk4-gperf-3.1/bin/gperf -DLUA_PRG=/nix/store/5q24jjv31ijwznspmvfqnl95ka0fsx8j-luajit-2.1.0-2021-10-27-env/bin/lua -DLIBLUV_LIBRARY=/nix/store/z294rsb6d8fyxal9qrjjlr5716jq53za-luajit-2.1.0-2021-10-27-luv-1.42.0-0/lib/lua/5.1/libluv.1.42.0.dylib -DUSE_BUNDLED=OFF 
-- The C compiler identification is Clang 11.1.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - failed
-- Check for working C compiler: /nix/store/3ap3mhd6zg3byiqqqyqbhr8phbwxca01-clang-wrapper-11.1.0/bin/clang
-- Check for working C compiler: /nix/store/3ap3mhd6zg3byiqqqyqbhr8phbwxca01-clang-wrapper-11.1.0/bin/clang - broken
[31mCMake Error at /nix/store/fxbkqqwm2x45nsmr9s30w7l55cj4494r-cmake-3.22.1/share/cmake-3.22/Modules/CMakeTestCCompiler.cmake:69 (message):
  The C compiler

    "/nix/store/3ap3mhd6zg3byiqqqyqbhr8phbwxca01-clang-wrapper-11.1.0/bin/clang"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /tmp/nix-build-neovim-unwrapped-0.6.1.drv-0/source/build/CMakeFiles/CMakeTmp
    
    Run Build Command(s):/nix/store/x106zq8vrcjqzxfr4k8ipv7alnc65ydz-gnumake-4.3/bin/make -f Makefile cmTC_476b7/fast && /nix/store/x106zq8vrcjqzxfr4k8ipv7alnc65ydz-gnumake-4.3/bin/make  -f CMakeFiles/cmTC_476b7.dir/build.make CMakeFiles/cmTC_476b7.dir/build
    make[1]: Entering directory '/private/tmp/nix-build-neovim-unwrapped-0.6.1.drv-0/source/build/CMakeFiles/CMakeTmp'
    Building C object CMakeFiles/cmTC_476b7.dir/testCCompiler.c.o
    /nix/store/3ap3mhd6zg3byiqqqyqbhr8phbwxca01-clang-wrapper-11.1.0/bin/clang    -MD -MT CMakeFiles/cmTC_476b7.dir/testCCompiler.c.o -MF CMakeFiles/cmTC_476b7.dir/testCCompiler.c.o.d -o CMakeFiles/cmTC_476b7.dir/testCCompiler.c.o -c /tmp/nix-build-neovim-unwrapped-0.6.1.drv-0/source/build/CMakeFiles/CMakeTmp/testCCompiler.c
    Linking C executable cmTC_476b7
    /nix/store/fxbkqqwm2x45nsmr9s30w7l55cj4494r-cmake-3.22.1/bin/cmake -E cmake_link_script CMakeFiles/cmTC_476b7.dir/link.txt --verbose=1
    /nix/store/3ap3mhd6zg3byiqqqyqbhr8phbwxca01-clang-wrapper-11.1.0/bin/clang -Wl,-search_paths_first -Wl,-headerpad_max_install_names CMakeFiles/cmTC_476b7.dir/testCCompiler.c.o -o cmTC_476b7 
    ld: library not found for -libc++
    clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
    make[1]: *** [CMakeFiles/cmTC_476b7.dir/build.make:100: cmTC_476b7] Error 1
    make[1]: Leaving directory '/private/tmp/nix-build-neovim-unwrapped-0.6.1.drv-0/source/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:127: cmTC_476b7/fast] Error 2
    
    

  

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:7 (project)

[0m
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-neovim-unwrapped-0.6.1.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-neovim-unwrapped-0.6.1.drv-0/source/build/CMakeFiles/CMakeError.log".
```
