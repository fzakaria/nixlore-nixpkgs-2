From: "maisem" <maisem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nsis: enable builds on darwin.
Date: Wed, 28 Apr 2021 14:46:47 +0000
Message-ID: <120903.c828516326@nixpkgs.nixlore.dev>
In-Reply-To: <120903@nixpkgs.nixlore.dev>
References: <120903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120903#issuecomment-828516326
X-GitHub-Login: maisem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't build on darwin:

It's building on my machine.
```
build flags: SKIPSTUBS=all SKIPPLUGINS=all SKIPUTILS=all SKIPMISC=all APPEND_CPPPATH=/nix/store/a3ivq0jmvxd819zj3315sbg422yrr15i-includes/include APPEND_LIBPATH=/nix/store/dka0aagxrkjfni0amnbgr9zkr9fy6b89-zlib-1.2.11/lib NSIS_CONFIG_CONST_DATA=no PREFIX=/nix/store/vc70m2430ijagnwxa3fg4pyf9d2v3dh0-nsis-3.06.1
scons: Reading SConscript files ...
Mkdir("build/urelease/config")
WARNING: VER_PACKED not set, defaulting to 0x03005666!
Delete("nsis-28-Apr-2021.cvs")
Delete(".instdist")
Delete(".test")
Using GNU tools configuration
Checking for compiler flag -fno-tree-loop-distribute-patterns... no
Checking for linker flag $MAP_FLAG... no
Checking for linker flag -s... yes
Checking for linker flag $MAP_FLAG... no
Checking for linker flag -s... yes
Checking for memcpy requirement... yes
Checking for memset requirement... yes
Checking for linker flag -pthread... yes
Checking for __BIG_ENDIAN__... no
gcc --version
Configured with: --prefix=/Applications/Xcode.app/Contents/Developer/usr --with-gxx-include-dir=/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/c++/4.2.1
Apple clang version 12.0.0 (clang-1200.0.32.29)
Target: x86_64-apple-darwin20.3.0
Thread model: posix
InstalledDir: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin
g++ --version
Configured with: --prefix=/Applications/Xcode.app/Contents/Developer/usr --with-gxx-include-dir=/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/c++/4.2.1
Apple clang version 12.0.0 (clang-1200.0.32.29)
Target: x86_64-apple-darwin20.3.0
Thread model: posix
InstalledDir: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin
Checking for C library gdi32... no
Checking for C library user32... no
Checking for C library pthread... yes
Checking for C library iconv... yes
Checking for C library shlwapi... no
Checking for C library oleaut32... no
Checking for C library z... yes
Checking for C library dl... yes
Checking for C library gdi32... no
Checking for C library iconv... yes
Checking for C library pthread... yes
Checking for C library user32... no
Checking for C library oleaut32... no
Checking for C library z... yes
Checking for C++ library cppunit... no
scons: done reading SConscript files.
scons: Building targets ...
```

Could it be related to missing gcc/g++?
```
gcc --version
sh: gcc: command not found
scons: *** Error 127
```
