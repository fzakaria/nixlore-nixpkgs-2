From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Fri, 29 Sep 2023 13:32:01 +0000
Message-ID: <256590.rc1341369607@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340390378@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340390378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1341369607
X-GitHub-Login: toonn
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

The original idea here was just not having to index stdenv over and over but shorter is probably even better.
