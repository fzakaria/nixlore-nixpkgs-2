From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_11: Fix RISC-V builds for compiler-rt.
Date: Thu, 26 Aug 2021 00:34:03 +0000
Message-ID: <135718.rc696202882@nixpkgs.nixlore.dev>
In-Reply-To: <135718.patch.1b9ab247bf7e@nixpkgs.nixlore.dev>
References: <135718@nixpkgs.nixlore.dev> <135718.patch.1b9ab247bf7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135718#discussion_r696202882
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
> @@ -240,7 +240,7 @@ let
>      };
>  
>      # N.B. condition is safe because without useLLVM both are the same.
> -    compiler-rt = if stdenv.hostPlatform.isAndroid || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
> +    compiler-rt = if stdenv.hostPlatform.isAndroid || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) || stdenv.hostPlatform.isRiscV

I now realize this part is not actually a riscv issue but a compiler-rt bug preventing builds without libc.
```
/build/compiler-rt-11.1.0.src/lib/builtins/int_util.c:57:10: fatal error: 'stdlib.h' file not found
#include <stdlib.h>
         ^~~~~~~~~~
```
This is fixed in https://reviews.llvm.org/D103876 which will be in LLVM 13. But for previous versions, I guess the condition should actually be
```suggestion
    compiler-rt = if stdenv.hostPlatform.isAndroid || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) || (stdenv.hostPlatform.libc == "newlib")
```
