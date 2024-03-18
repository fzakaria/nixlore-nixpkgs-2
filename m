From: "JustAnotherCodemonkey" <JustAnotherCodemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.clangUseLLVM cannot find libunwind.so
Date: Mon, 18 Mar 2024 00:24:41 +0000
Message-ID: <201591.c2002680161@nixpkgs.nixlore.dev>
In-Reply-To: <201591@nixpkgs.nixlore.dev>
References: <201591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201591#issuecomment-2002680161
X-GitHub-Login: JustAnotherCodemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Have the following in your configuration.nix for your system packages:
> > ```
> > clang-tools
> > llvmPackages.clangUseLLVM
> > llvmPackages.bintools
> > ```
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> > Clang a c file. It gives and error. Clang a c file with -fuse-ld=lld and it gives the above error
>
> @JustAnotherCodemonkey Sorry but I failed to reproduce this, clang compiles without error on my machine. Could you provide the commit of your nixpkgs, the running platform, and a debug trace by running `NIX_DEBUG=1 clang -fuse-ld=lld -v a.c`.

@SharzyL
```
$ NIX_DEBUG=1 clang -fuse-ld=lld -v tester.c
HARDENING: disabled flags: pie pic format stackprotector fortify strictoverflow
extra flags before to /nix/store/pw7xsl0b4g7izz8hq2s5zkying2i7a4g-clang-16.0.6/bin/clang:
  -Wl\,-dynamic-linker=/nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/ld-linux-x86-64.so.2
  -target
  x86_64-unknown-linux-gnu
original flags to /nix/store/pw7xsl0b4g7izz8hq2s5zkying2i7a4g-clang-16.0.6/bin/clang:
  -fuse-ld=lld
  -v
  tester.c
extra flags after to /nix/store/pw7xsl0b4g7izz8hq2s5zkying2i7a4g-clang-16.0.6/bin/clang:
  -B/nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/
  -idirafter
  /nix/store/zzwrkd2n3blr2m5ydm6236kbisvldj73-glibc-2.38-44-dev/include
  --gcc-toolchain=/nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0
  -B/nix/store/nzfgg5hbc3v4qisqj0ah9wdrbfszgfin-clang-16.0.6-lib/lib
  -resource-dir=/nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/resource-root
  -rtlib=compiler-rt
  -Wno-unused-command-line-argument
  -B/nix/store/8yp6irxxi36xqdfshbqgssv37zcplafy-compiler-rt-libc-16.0.6/lib
  --unwindlib=libunwind
  -B/nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/bin/
  -L/nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib
  -L/nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0//lib
  -L/nix/store/l0ydz31lwa97zickpsxj2vmprcigh1m4-gcc-12.3.0-libgcc/lib
  -L/nix/store/nzfgg5hbc3v4qisqj0ah9wdrbfszgfin-clang-16.0.6-lib/lib
clang version 16.0.6
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/pw7xsl0b4g7izz8hq2s5zkying2i7a4g-clang-16.0.6/bin
Found candidate GCC installation: /nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0
Found candidate GCC installation: /nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0
Selected GCC installation: /nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0
Candidate multilib: .;@m64
Selected multilib: .;@m64
 "/nix/store/pw7xsl0b4g7izz8hq2s5zkying2i7a4g-clang-16.0.6/bin/clang-16" -cc1 -triple x86_64-unknown-linux-gnu -emit-obj -mrelax-all -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name tester.c -mrelocation-model pic -pic-level 2 -pic-is-pie -mframe-pointer=all -fmath-errno -ffp-contract=on -fno-rounding-math -mconstructor-aliases -funwind-tables=2 -target-cpu x86-64 -tune-cpu generic -mllvm -treat-scalable-fixed-error-as-warning -debugger-tuning=gdb -v -fcoverage-compilation-dir=/home/sophiaw -nostdsysteminc -resource-dir /nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/resource-root -idirafter /nix/store/zzwrkd2n3blr2m5ydm6236kbisvldj73-glibc-2.38-44-dev/include -internal-isystem /nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/resource-root/include -Wno-unused-command-line-argument -fdebug-compilation-dir=/home/sophiaw -ferror-limit 19 -fgnuc-version=4.2.1 -fcolor-diagnostics -faddrsig -D__GCC_HAVE_DWARF2_CFI_ASM=1 -o /tmp/tester-d91761.o -x c tester.c
clang -cc1 version 16.0.6 based upon LLVM 16.0.6 default target x86_64-unknown-linux-gnu
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/resource-root/include
 /nix/store/zzwrkd2n3blr2m5ydm6236kbisvldj73-glibc-2.38-44-dev/include
End of search list.
 "/etc/profiles/per-user/sophiaw/bin/ld.lld" -pie --hash-style=gnu --eh-frame-hdr -m elf_x86_64 -o a.out /nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/Scrt1.o /nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/crti.o /nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/resource-root/lib/linux/clang_rt.crtbegin-x86_64.o -L/nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib -L/nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0//lib -L/nix/store/l0ydz31lwa97zickpsxj2vmprcigh1m4-gcc-12.3.0-libgcc/lib -L/nix/store/nzfgg5hbc3v4qisqj0ah9wdrbfszgfin-clang-16.0.6-lib/lib -L/nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0 -L/nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0/../../../../lib64 -dynamic-linker=/nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/ld-linux-x86-64.so.2 /tmp/tester-d91761.o /nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/resource-root/lib/linux/libclang_rt.builtins-x86_64.a --as-needed -lunwind --no-as-needed -lc /nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/resource-root/lib/linux/libclang_rt.builtins-x86_64.a --as-needed -lunwind --no-as-needed /nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/resource-root/lib/linux/clang_rt.crtend-x86_64.o /nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/crtn.o
HARDENING: disabled flags: relro pie bindnow
extra flags before to /nix/store/d6ini38wpv8f7ikkzj9bm15fqarfx9q5-llvm-binutils-16.0.6/bin/ld.lld:
  ''
original flags to /nix/store/d6ini38wpv8f7ikkzj9bm15fqarfx9q5-llvm-binutils-16.0.6/bin/ld.lld:
  -pie
  --hash-style=gnu
  --eh-frame-hdr
  -m
  elf_x86_64
  -o
  a.out
  /nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/Scrt1.o
  /nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/crti.o
  /nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/resource-root/lib/linux/clang_rt.crtbegin-x86_64.o
  -L/nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib
  -L/nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0//lib
  -L/nix/store/l0ydz31lwa97zickpsxj2vmprcigh1m4-gcc-12.3.0-libgcc/lib
  -L/nix/store/nzfgg5hbc3v4qisqj0ah9wdrbfszgfin-clang-16.0.6-lib/lib
  -L/nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0
  -L/nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0/../../../../lib64
  -dynamic-linker=/nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/ld-linux-x86-64.so.2
  /tmp/tester-d91761.o
  /nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/resource-root/lib/linux/libclang_rt.builtins-x86_64.a
  --as-needed
  -lunwind
  --no-as-needed
  -lc
  /nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/resource-root/lib/linux/libclang_rt.builtins-x86_64.a
  --as-needed
  -lunwind
  --no-as-needed
  /nix/store/32wbjm8xlndqkgx4rnk3r699aj8kcfn2-clang-wrapper-16.0.6/resource-root/lib/linux/clang_rt.crtend-x86_64.o
  /nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib/crtn.o
extra flags after to /nix/store/d6ini38wpv8f7ikkzj9bm15fqarfx9q5-llvm-binutils-16.0.6/bin/ld.lld:
  -rpath
  /nix/store/1zy01hjzwvvia6h9dq5xar88v77fgh9x-glibc-2.38-44/lib
ld.lld: error: unable to find library -lunwind
ld.lld: error: unable to find library -lunwind
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
How do I get the commit of my nixpkgs? I tried sudo nix-channel --update and it still doesn't work.
