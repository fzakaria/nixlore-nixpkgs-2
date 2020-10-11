From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm{8,11}-ce: init at 20.2.0
Date: Sun, 11 Oct 2020 22:48:01 +0000
Message-ID: <99631.c706779542@nixpkgs.nixlore.dev>
In-Reply-To: <99631@nixpkgs.nixlore.dev>
References: <99631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99631#issuecomment-706779542
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix one error but I need to find out why the -fuse-ld flag is always paassed

```
env NIX_CFLAGS_LINK= NIX_CFLAGS= C_FLAGS= /nix/store/x9j3vxmad2zxi4q7hnn168j25j7wyhzz-graalvm11-ce-20.2.0/lib/llvm/bin/clang --graalvm-print-cmd test.c -o test
GraalVM wrapper script for clang
GraalVM version: 20.2.0
running: /nix/store/x9j3vxmad2zxi4q7hnn168j25j7wyhzz-graalvm11-ce-20.2.0/lib/llvm/bin/clang -I/nix/store/x9j3vxmad2zxi4q7hnn168j25j7wyhzz-graalvm11-ce-20.2.0/languages/llvm/native/include -I/nix/store/x9j3vxmad2zxi4q7hnn168j25j7wyhzz-graalvm11-ce-20.2.0/languages/llvm/include -stdlib=libc++ -Wno-unused-command-line-argument -flto=full -g -O1 -L/nix/store/x9j3vxmad2zxi4q7hnn168j25j7wyhzz-graalvm11-ce-20.2.0/languages/llvm/native/lib -fuse-ld=/nix/store/x9j3vxmad2zxi4q7hnn168j25j7wyhzz-graalvm11-ce-20.2.0/lib/llvm/bin/ld.lld -Wl,--mllvm=-lto-embed-bitcode,--lto-O0 --graalvm-print-cmd test.c -o test
```

But it seems this could be a graalvm thing and not nix https://github.com/oracle/graal/blob/3cd4bda0868432f72cc33203db598ff88eedc558/sulong/projects/com.oracle.truffle.llvm.toolchain.launchers/src/com/oracle/truffle/llvm/toolchain/launchers/common/ClangLikeBase.java#L174-L180

(help possibly needed):
https://github.com/glittershark/nixpkgs/pull/1
