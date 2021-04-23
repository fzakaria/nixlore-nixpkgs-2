From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Fri, 23 Apr 2021 03:52:51 +0000
Message-ID: <92708.c825366880@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-825366880
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explanations of errors:

### jxrlib incompatible

```
error: Package ‘jxrlib-1.1’ in /Users/uri/github/NixOS/nixpkgs/pkgs/development/libraries/jxrlib/default.nix:21 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

### big sur issue

```
-- Detecting C compiler ABI info - failed
-- Check for working C compiler: /nix/store/gkcr1p2x0psdc31bavmqbfb2nwq0d6jn-clang-wrapper-7.1.0/bin/clang
-- Check for working C compiler: /nix/store/gkcr1p2x0psdc31bavmqbfb2nwq0d6jn-clang-wrapper-7.1.0/bin/clang - broken
CMake Error at /nix/store/z7qvx6wbvmjvs767g06h03pkzr5aqn6i-cmake-3.18.2/share/cmake-3.18/Modules/CMakeTestCCompiler.cmake:66 (message):
  The C compiler

    "/nix/store/gkcr1p2x0psdc31bavmqbfb2nwq0d6jn-clang-wrapper-7.1.0/bin/clang"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /tmp/nix-build-libjpeg-turbo-2.0.5.drv-0/source/build/CMakeFiles/CMakeTmp

    Run Build Command(s):/nix/store/c3v8mz19las3k4afgqfjj9h054yv9sbz-gnumake-4.3/bin/make cmTC_a5f98/fast && /nix/store/c3v8mz19las3k4afgqfjj9h054yv9sbz-gnumake-4.3/bin/make  -f CMakeFiles/cmTC_a5f98.dir/build.make CMakeFiles/cmTC_a5f98.dir/build
    make[1]: Entering directory '/private/tmp/nix-build-libjpeg-turbo-2.0.5.drv-0/source/build/CMakeFiles/CMakeTmp'
    Building C object CMakeFiles/cmTC_a5f98.dir/testCCompiler.c.o
    /nix/store/gkcr1p2x0psdc31bavmqbfb2nwq0d6jn-clang-wrapper-7.1.0/bin/clang   -arch x86_64 -o CMakeFiles/cmTC_a5f98.dir/testCCompiler.c.o -c /tmp/nix-build-libjpeg-turbo-2.0.5.drv-0/source/build/CMakeFiles/CMakeTmp/testCCompiler.c
    Linking C executable cmTC_a5f98
    /nix/store/z7qvx6wbvmjvs767g06h03pkzr5aqn6i-cmake-3.18.2/bin/cmake -E cmake_link_script CMakeFiles/cmTC_a5f98.dir/link.txt --verbose=1
    /nix/store/gkcr1p2x0psdc31bavmqbfb2nwq0d6jn-clang-wrapper-7.1.0/bin/clang  -arch x86_64 -Wl,-search_paths_first -Wl,-headerpad_max_install_names CMakeFiles/cmTC_a5f98.dir/testCCompiler.c.o -o cmTC_a5f98
    ld: warning: passed two min versions (10.12.0, 10.12) for platform macOS. Using 10.12.
    ld: file not found: /usr/lib/system/libcache.dylib for architecture x86_64
    clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
    make[1]: *** [CMakeFiles/cmTC_a5f98.dir/build.make:106: cmTC_a5f98] Error 1
    make[1]: Leaving directory '/private/tmp/nix-build-libjpeg-turbo-2.0.5.drv-0/source/build/CMakeFiles/CMakeTmp'
    make: *** [Makefile:140: cmTC_a5f98/fast] Error 2





  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:7 (project)

```
### probably big sur issue
```
checking for gcc... clang
checking whether the C compiler works... no
configure: error: in `/private/tmp/nix-build-bison-3.7.3.drv-0/bison-3.7.3':
configure: error: C compiler cannot create executables
See `config.log' for more details
builder for '/nix/store/1x46w6dy0al2y4xx8fshc7l4dy9db3v3-bison-3.7.3.drv' failed with exit code 77
```
### 404
```
trying https://sourceforge.net/code-snapshots/svn/f/fr/freeimage/svn/freeimage-svn-r1859.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
```
### chmod
```
unpacking sources
unpacking source archive /nix/store/dpsnbzmcbaqnk1nmhxzfll66vqf5jibs-svn-r1859
source root is FreeImage/trunk
chmod: cannot access 'FreeImage/trunk': No such file or directory
```
### install
```
make -f Makefile.osx install 
make[1]: Entering directory '/private/tmp/nix-build-freeimage-unstable-2020-07-04.drv-0/svn-r1859/FreeImage/trunk'
install Source/FreeImage.h /usr/local/include
install: cannot create regular file '/usr/local/include': Permission denied
make[1]: *** [Makefile.osx:107: install] Error 1
```
