From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_11: Fix RISC-V builds for compiler-rt.
Date: Thu, 26 Aug 2021 00:39:38 +0000
Message-ID: <135718.rc696204588@nixpkgs.nixlore.dev>
In-Reply-To: <135718.patch.1b9ab247bf7e@nixpkgs.nixlore.dev>
References: <135718@nixpkgs.nixlore.dev> <135718.patch.1b9ab247bf7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135718#discussion_r696204588
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
> @@ -227,7 +227,7 @@ let
>  
>      compiler-rt-libc = callPackage ./compiler-rt {
>        inherit llvm_meta;
> -      stdenv = if (stdenv.hostPlatform.useLLVM or false) || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
> +      stdenv = if (stdenv.hostPlatform.useLLVM or false) || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) || stdenv.hostPlatform.isRiscV

Looks like this is only an issue on riscv32: https://reviews.llvm.org/D43106#1019077

```suggestion
      stdenv = if (stdenv.hostPlatform.useLLVM or false) || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) || (stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.is32bit)
```

And I think the same should be done for compiler-rt-no-libc (which doesn't work currently for the reason in my other comment)

Maybe we should also add an assertion to compiler-rt for future travelers, like
```nix
# https://reviews.llvm.org/D43106#1019077
assert (stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.is32bit) -> stdenv.cc.isClang
```
