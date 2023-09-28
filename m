From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 20:38:12 +0000
Message-ID: <256590.rc1340643340@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340379371@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340379371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340643340
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
> @@ -271,23 +275,29 @@ let
> [...]
>      libcxx = callPackage ./libcxx {
>        inherit llvm_meta;
> -      stdenv = if (stdenv.hostPlatform.useLLVM or false) || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
> -               then overrideCC stdenv buildLlvmTools.clangNoLibcxx
> -               else stdenv;
> +      stdenv = if stdenv.hostPlatform.isDarwin && (stdenv.buildPlatform != stdenv.hostPlatform)
> +        then overrideCC darwin.stdenvNoCF buildLlvmTools.clangNoLibcxx
> +        else if stdenv.hostPlatform.useLLVM or false || stdenv.isDarwin

I made the change to match how the newer LLVM derivations are written. It may not strictly need it, but it’s easier when both architectures follow the same code paths.
