From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_11: Fix RISC-V builds for compiler-rt.
Date: Sun, 29 Aug 2021 03:11:51 +0000
Message-ID: <135718.rc697947987@nixpkgs.nixlore.dev>
In-Reply-To: <135718.patch.1b9ab247bf7e@nixpkgs.nixlore.dev>
References: <135718@nixpkgs.nixlore.dev> <135718.patch.1b9ab247bf7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135718#discussion_r697947987
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -1,5 +1,8 @@
>  { lib, stdenv, llvm_meta, version, fetch, cmake, python3, libllvm, libcxxabi }:
>  
> +# https://reviews.llvm.org/D43106#1019077
> +assert (stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.is32bit) -> stdenv.cc.isClang;

It's impossible to override derivations with failing asserts #53487. Please use `meta.broken` instead.
