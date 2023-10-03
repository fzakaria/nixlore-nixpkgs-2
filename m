From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Tue, 03 Oct 2023 20:31:37 +0000
Message-ID: <256590.rc1344703595@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340385941@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340385941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1344703595
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
> @@ -271,23 +275,29 @@ let
> [...]
>      };
>  
>      libcxxabi = callPackage ./libcxxabi {
>        inherit llvm_meta;
> -      stdenv = if (stdenv.hostPlatform.useLLVM or false) || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
> -               then overrideCC stdenv buildLlvmTools.clangNoLibcxx
> -               else stdenv;
> +      stdenv = if stdenv.hostPlatform.isDarwin && (stdenv.buildPlatform != stdenv.hostPlatform)

Ah, okay. I kept the changes localized to the relevant files. I’ll push the updated PR later tonight. It also includes a fix for Csu, which broke the Wine build.
