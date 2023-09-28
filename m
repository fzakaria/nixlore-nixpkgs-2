From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 15:55:36 +0000
Message-ID: <256590.rc1340367730@nixpkgs.nixlore.dev>
In-Reply-To: <256590.r1649207815@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.r1649207815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340367730
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
> @@ -248,9 +249,12 @@ let
> [...]
>        inherit llvm_meta;
> -      stdenv = if (stdenv.hostPlatform.useLLVM or false) || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) || (stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.is32bit)
> -               then overrideCC stdenv buildLlvmTools.clangNoCompilerRtWithLibc
> -               else stdenv;
> +      # Build compiler-rt without CF to prevent an infinite recursion when cross-compiling to Darwin.
> +      stdenv = if stdenv.hostPlatform.isDarwin && (stdenv.buildPlatform != stdenv.hostPlatform)
> +        then overrideCC darwin.stdenvNoCF buildLlvmTools.clangNoCompilerRtWithLibc
> +        else if stdenv.hostPlatform.useLLVM or false || stdenv.isDarwin || (stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.is32bit)

Looks like we're dropping the `isDarwin && isAarch64` case here. That means aarch64-darwin doesn't need the overrideCC for a native build anymore?
