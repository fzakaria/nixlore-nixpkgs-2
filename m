From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimagedenoise: fix cmake tbb discovery
Date: Fri, 17 Feb 2023 20:19:08 +0000
Message-ID: <216853.c1435221960@nixpkgs.nixlore.dev>
In-Reply-To: <216853@nixpkgs.nixlore.dev>
References: <216853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216853#issuecomment-1435221960
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 216853` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- blender
- blender-hip
- openimagedenoise_1_2_x
- python310Packages.bpycv

  1 package built:

- openimagedenoise

openimagedenoise_1_2_x issue unrelated. was already broken before the tbb split (https://github.com/NixOS/nixpkgs/pull/212787) at c69ebebea7ac954ec70bbe8334dbe2595e85a666
```
[ 94%] Built target OpenImageDenoise
[ 96%] Building CXX object apps/CMakeFiles/oidnTest.dir/oidnTest.cpp.o
[ 96%] Building CXX object apps/CMakeFiles/oidnBenchmark.dir/oidnBenchmark.cpp.o
[ 97%] Building CXX object apps/CMakeFiles/oidnDenoise.dir/oidnDenoise.cpp.o
In file included from /nix/store/4grm35slwd5il8v9sfkibl164ays38hp-glibc-2.35-224-dev/include/signal.h:328,
                 from /build/source/apps/catch.hpp:7978,
                 from /build/source/apps/oidnTest.cpp:12:
/build/source/apps/catch.hpp:10763:58: error: call to non-'constexpr' function 'long int sysconf(int)'
10763 |     static constexpr std::size_t sigStackSize = 32768 >= MINSIGSTKSZ ? 32768 : MINSIGSTKSZ;
      |                                                          ^~~~~~~~~~~
In file included from /nix/store/4grm35slwd5il8v9sfkibl164ays38hp-glibc-2.35-224-dev/include/bits/sigstksz.h:24:
/nix/store/4grm35slwd5il8v9sfkibl164ays38hp-glibc-2.35-224-dev/include/unistd.h:640:17: note: 'long int sysconf(int)' declared here
  640 | extern long int sysconf (int __name) __THROW;
      |                 ^~~~~~~
/build/source/apps/catch.hpp:10822:45: error: size of array 'altStackMem' is not an integral constant-expression
10822 |     char FatalConditionHandler::altStackMem[sigStackSize] = {};
      |                                             ^~~~~~~~~~~~
[ 98%] Linking CXX executable ../oidnDenoise
[ 98%] Built target oidnDenoise
make[2]: *** [apps/CMakeFiles/oidnTest.dir/build.make:76: apps/CMakeFiles/oidnTest.dir/oidnTest.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:278: apps/CMakeFiles/oidnTest.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 99%] Linking CXX executable ../oidnBenchmark
[ 99%] Built target oidnBenchmark
make: *** [Makefile:156: all] Error 2
```
