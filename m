From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 20:40:11 +0000
Message-ID: <256590.rc1340644856@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340367730@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340367730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340644856
X-GitHub-Login: reckenrode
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

The reason for having these two cases is because building without CF prevents building the sanitizers (because ASAN requires CoreFoundation). Ideally, the native builds would have sanitizers. This actually fixes aarch64-darwin to build sanitizers since it’s not building them currently.
