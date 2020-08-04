From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang, cc-wrapper: Move `--gcc-toolchain` logic into CC wrapper
Date: Tue, 04 Aug 2020 14:39:16 +0000
Message-ID: <94582.rc465101292@nixpkgs.nixlore.dev>
In-Reply-To: <94582.rc464864500@nixpkgs.nixlore.dev>
References: <94582@nixpkgs.nixlore.dev> <94582.rc464864500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94582#discussion_r465101292
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -265,6 +265,7 @@ stdenv.mkDerivation {
>      ##
>      + optionalString (isClang && libcxx == null && !(stdenv.targetPlatform.useLLVM or false) && gccForLibs != null) ''
>  
> +      echo "--gcc-toolchain=${gccForLibs}" >> $out/nix-support/cc-cflags

On macOS `libcxx != null` so it shouldn't. On the other hand it might be needed with `libcxxClang` and not have it.

We might need to also make cc-wrapper libgcc/compiler-rt aware (something we probably should do in general) to fix that case if it is indeed messed up for `libcxxClang`.
