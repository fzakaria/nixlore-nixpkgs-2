From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Downgrade llvmPackages_latest to 12 on Darwin
Date: Fri, 19 Nov 2021 19:23:35 +0000
Message-ID: <146517.c974344690@nixpkgs.nixlore.dev>
In-Reply-To: <146517@nixpkgs.nixlore.dev>
References: <146517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146517#issuecomment-974344690
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For an actual fix, building `llvmPackages_13` with `llvmPackages_12.stdenv` seems to fix the [original problem](https://github.com/NixOS/nixpkgs/pull/133217#issuecomment-895742807) and makes the compile phase succeed, but then it fails when linking the dynamic library. I haven't found a solution to this yet, and judging from the package definitions, neither [Homebrew](https://github.com/Homebrew/homebrew-core/blob/master/Formula/llvm.rb) nor [Macports](https://github.com/macports/macports-ports/blob/master/lang/llvm-13/Portfile) seem to suffer from this problem.



```
[ 97%] Linking CXX static library ../lib/libc++.a
/nix/store/hzkyp1z5amrp9b01hiim19p1wwyf1hjz-cctools-port-949.0.1/bin/ranlib: file: ../lib/libc++.a(functional.cpp.o) has no symbols
/nix/store/3sp84cykwfbyxyyzy5y8dxifgfhs1bx0-cctools-binutils-darwin-949.0.1/bin/ranlib: file: ../lib/libc++.a(functional.cpp.o) has no symbols
[ 98%] Linking CXX shared library ../lib/libc++.dylib
[ 98%] Built target cxx_static
ld: requested re-export symbol std::set_unexpected(void (*)()) is not from a dylib, but from CMakeFiles/cxx_shared.dir/exception.cpp.o
 file 'CMakeFiles/cxx_shared.dir/exception.cpp.o' for architecture x86_64
clang-12: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/CMakeFiles/cxx_shared.dir/build.make:737: lib/libc++.1.0.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:471: src/CMakeFiles/cxx_shared.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
