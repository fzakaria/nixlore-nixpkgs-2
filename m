From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 16:13:13 +0000
Message-ID: <256590.rc1340387725@nixpkgs.nixlore.dev>
In-Reply-To: <256590.r1649207815@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.r1649207815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340387725
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/default.nix b/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
> @@ -49,15 +49,15 @@ stdenv.mkDerivation {
>      "-DCMAKE_ASM_COMPILER_TARGET=${stdenv.hostPlatform.config}"
>    ] ++ lib.optionals (haveLibc && stdenv.hostPlatform.libc == "glibc") [
>      "-DSANITIZER_COMMON_CFLAGS=-I${libxcrypt}/include"
> -  ] ++ lib.optionals (useLLVM || bareMetal || isMusl || isDarwinStatic) [
> +  ] ++ lib.optionals (useLLVM || bareMetal || isMusl || isDarwinCross) [

These options are no longer needed for native static builds?
