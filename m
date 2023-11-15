From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.compiler-rt missing many libs on i686
Date: Wed, 15 Nov 2023 20:58:11 +0000
Message-ID: <97688.c1813252086@nixpkgs.nixlore.dev>
In-Reply-To: <97688@nixpkgs.nixlore.dev>
References: <97688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97688#issuecomment-1813252086
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build ".#pkgsi686Linux.llvmPackages.compiler-rt"`

```shell
$ \ls ./result/lib/linux
clang_rt.crtbegin-i686.o	 libclang_rt.fuzzer-i686.a		libclang_rt.scudo_standalone_cxx-i686.a
clang_rt.crtend-i686.o		 libclang_rt.fuzzer_no_main-i686.a	libclang_rt.scudo_standalone-i686.a
libclang_rt.asan_cxx-i686.a	 libclang_rt.gwp_asan-i686.a		libclang_rt.stats_client-i686.a
libclang_rt.asan_cxx-i686.a.syms  libclang_rt.lsan-i686.a		libclang_rt.stats-i686.a
libclang_rt.asan-i686.a		 libclang_rt.profile-i686.a		libclang_rt.ubsan_minimal-i686.a
libclang_rt.asan-i686.a.syms	 libclang_rt.safestack-i686.a		libclang_rt.ubsan_minimal-i686.so
libclang_rt.asan-i686.so	 libclang_rt.scudo_cxx-i686.a		libclang_rt.ubsan_standalone_cxx-i686.a
libclang_rt.asan-preinit-i686.a   libclang_rt.scudo_cxx_minimal-i686.a	libclang_rt.ubsan_standalone_cxx-i686.a.syms
libclang_rt.builtins-i386.a	 libclang_rt.scudo-i686.a		libclang_rt.ubsan_standalone-i686.a
libclang_rt.builtins-i686.a	 libclang_rt.scudo-i686.so		libclang_rt.ubsan_standalone-i686.a.syms
libclang_rt.cfi_diag-i686.a	 libclang_rt.scudo_minimal-i686.a	libclang_rt.ubsan_standalone-i686.so
libclang_rt.cfi-i686.a		 libclang_rt.scudo_minimal-i686.so
```

Now the files are there but i686 instead of i386



`pkgsi686Linux.tests.cc-wrapper.llvmTests.llvmPackages.clang` fails

```shell
 checking whether sanitizers are fully functional...
/nix/store/k77kd0iqq9im8k6ds23r4wb6qw3dpppf-binutils-2.40/bin/ld: cannot find /nix/store/8hpqmfgnkyd11vsgcbvybs4zhi07g8r2-clang-wrapper-11.1.0/resource-root/lib/linux/libclang_rt.asan-i386.a: No such file or directory
```
