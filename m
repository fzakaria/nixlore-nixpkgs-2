From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 20:41:56 +0000
Message-ID: <256590.rc1340646420@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340390378@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340390378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340646420
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
> @@ -317,9 +317,12 @@ in let
>  
>      compiler-rt-libc = callPackage ./compiler-rt {
>        inherit llvm_meta;
> -      stdenv = if stdenv.hostPlatform.useLLVM or false || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
> -               then overrideCC stdenv buildLlvmTools.clangNoCompilerRtWithLibc
> -               else stdenv;
> +      # Build compiler-rt without CF to prevent an infinite recursion when cross-compiling to Darwin.
> +      stdenv = if stdenv.hostPlatform.isDarwin && (stdenv.buildPlatform != stdenv.hostPlatform)

See above. If the idea is to define an `isDarwinCross`, I’ll do it the same way for both.
