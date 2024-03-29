From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Fri, 29 Mar 2024 15:46:49 +0000
Message-ID: <243619.c2027406476@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-2027406476
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I cross-compiled `integer-simple.ghc8107` and `native-bignum.ghc{902,925,926,927,928,945,946,947,948}` from x86_64 to riscv64. Everything built just fine. However, there are x86_64 specific store paths leaking into the result. I tried to test basic functionality on a riscv64 machine.

The host platform's llvm is referenced. Is that even used for an unregisterised build?
```
$ ghc --version
The Glorious Glasgow Haskell Compilation System, version 8.10.7
$ ghc --info | grep -i llvm
 ,("LLVM target","riscv64-unknown-linux")
 ,("LLVM llc command","/nix/store/vcxvkk05f3fb3175bk8b9r4pa849l6cd-llvm-12.0.1/bin/llc")
 ,("LLVM opt command","/nix/store/vcxvkk05f3fb3175bk8b9r4pa849l6cd-llvm-12.0.1/bin/opt")
 ,("LLVM clang command","clang")
$ file /nix/store/vcxvkk05f3fb3175bk8b9r4pa849l6cd-llvm-12.0.1/bin/llc
/nix/store/vcxvkk05f3fb3175bk8b9r4pa849l6cd-llvm-12.0.1/bin/llc: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/1rm6sr6ixxzipv5358x0cmaw8rs84g2j-glibc-2.38-44/lib/ld-linux-x86-64.so.2, BuildID[sha1]=8a085589d1caa5f6d7eb2bc59ec420fe188151d7, for GNU/Linux 3.10.0, not stripped
$ file /nix/store/vcxvkk05f3fb3175bk8b9r4pa849l6cd-llvm-12.0.1/bin/opt
/nix/store/vcxvkk05f3fb3175bk8b9r4pa849l6cd-llvm-12.0.1/bin/opt: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/1rm6sr6ixxzipv5358x0cmaw8rs84g2j-glibc-2.38-44/lib/ld-linux-x86-64.so.2, BuildID[sha1]=7903cd1677264d41f42a61aa0faec1b20827042e, for GNU/Linux 3.10.0, not stripped
```

Compiling a simple hello world fails because it references the host platform's C compiler
```
$ ghc --info | grep 'C compiler command'
 ,("C compiler command","/nix/store/haai65bgzwfq3m954f3148yl76y2wgcc-gcc-wrapper-13.2.0/bin/cc")
$ ghc --make main.hs
[1 of 1] Compiling Main             ( main.hs, main.o )
/nix/store/haai65bgzwfq3m954f3148yl76y2wgcc-gcc-wrapper-13.2.0/bin/cc: runInteractiveProcess: posix_spawnp: invalid argument (Exec format error)
$ head -n1 /nix/store/haai65bgzwfq3m954f3148yl76y2wgcc-gcc-wrapper-13.2.0/bin/cc
#! /nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash
$ file /nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash
/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/1rm6sr6ixxzipv5358x0cmaw8rs84g2j-glibc-2.38-44/lib/ld-linux-x86-64.so.2, BuildID[sha1]=3b212210bbdd58aef6576efc0c8bf8808e0ff53d, for GNU/Linux 3.10.0, not stripped
```
