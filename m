From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 20:41:21 +0000
Message-ID: <256590.rc1340645962@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340387725@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340387725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340645962
X-GitHub-Login: reckenrode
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

Native static is a form of cross-compilation, so it gets included in this check.
