From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_13.libcxx: fix darwin build
Date: Wed, 24 Nov 2021 19:59:42 +0000
Message-ID: <147289.c978180579@nixpkgs.nixlore.dev>
In-Reply-To: <147289@nixpkgs.nixlore.dev>
References: <147289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147289#issuecomment-978180579
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm marking this as draft because I found out that building `llvmPackages_13` with `llvmPackages_12` fixes `libcxx`, but breaks `llvm`.
```
building
'/nix/store/ba45qlpblgyabh8kl00d14fxzb8b1307-llvm-13.0.0/lib' -> '/private/tmp/nix-build-llvm-13.0.0.drv-1/source/llvm/build/lib'
build flags: -j4 -l4 SHELL=/nix/store/r42x7q316gznkm5y9b0cl4564g174zyl-bash-5.1-p8/bin/bash
[  0%] Generating VCSRevision.h
[  0%] Creating export file for LLVMHello
[  0%] Building CXX object utils/TableGen/CMakeFiles/obj.llvm-tblgen.dir/AsmMatcherEmitter.cpp.o
[  1%] Building CXX object lib/Demangle/CMakeFiles/LLVMDemangle.dir/Demangle.cpp.o
CMake Warning at /tmp/nix-build-llvm-13.0.0.drv-1/source/llvm/cmake/modules/VersionFromVCS.cmake:49 (message):
  Git not found.  Version cannot be determined.
Call Stack (most recent call first):
  /tmp/nix-build-llvm-13.0.0.drv-1/source/llvm/cmake/modules/GenerateVersionFromVCS.cmake:23 (get_source_info)
  /tmp/nix-build-llvm-13.0.0.drv-1/source/llvm/cmake/modules/GenerateVersionFromVCS.cmake:45 (append_info)


[  1%] Built target LLVMHello_exports
[  1%] Building CXX object lib/Demangle/CMakeFiles/LLVMDemangle.dir/ItaniumDemangle.cpp.o
[  1%] Built target llvm_vcsrevision_h
[  1%] Building CXX object lib/Demangle/CMakeFiles/LLVMDemangle.dir/MicrosoftDemangle.cpp.o
[  1%] Building CXX object utils/PerfectShuffle/CMakeFiles/llvm-PerfectShuffle.dir/PerfectShuffle.cpp.o
[  2%] Linking CXX executable ../../bin/llvm-PerfectShuffle
[  2%] Building C object utils/count/CMakeFiles/count.dir/count.c.o
Undefined symbols for architecture x86_64:
  "operator new(unsigned long)", referenced from:
      std::__1::ostreambuf_iterator<char, std::__1::char_traits<char> > std::__1::__pad_and_output<char, std::__1::char_traits<char> >(std::__1::ostreambuf_iterator<char, std::__1::char_traits<char> >, char const*, char const*, char const*, std::__1::ios_base&, char) in PerfectShuffle.cpp.o
      Operator::Operator(unsigned short, char const*, unsigned int, unsigned int) in PerfectShuffle.cpp.o
  "operator delete(void*)", referenced from:
      std::__1::vector<Operator*, std::__1::allocator<Operator*> >::~vector() in PerfectShuffle.cpp.o
      std::__1::ostreambuf_iterator<char, std::__1::char_traits<char> > std::__1::__pad_and_output<char, std::__1::char_traits<char> >(std::__1::ostreambuf_iterator<char, std::__1::char_traits<char> >, char const*, char const*, char const*, std::__1::ios_base&, char) in PerfectShuffle.cpp.o
      Operator::Operator(unsigned short, char const*, unsigned int, unsigned int) in PerfectShuffle.cpp.o
ld: symbol(s) not found for architecture x86_64
clang-12: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [utils/PerfectShuffle/CMakeFiles/llvm-PerfectShuffle.dir/build.make:97: bin/llvm-PerfectShuffle] Error 1
make[1]: *** [CMakeFiles/Makefile2:25003: utils/PerfectShuffle/CMakeFiles/llvm-PerfectShuffle.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
