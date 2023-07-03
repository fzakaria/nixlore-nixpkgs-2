From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: Fix building with -march=native
Date: Mon, 03 Jul 2023 18:43:58 +0000
Message-ID: <237387.rc1251189705@nixpkgs.nixlore.dev>
In-Reply-To: <237387.patch.c62b3c7ed958@nixpkgs.nixlore.dev>
References: <237387@nixpkgs.nixlore.dev> <237387.patch.c62b3c7ed958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237387#discussion_r1251189705
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "--enable-hashes=${enableHashes}"
>      "--enable-obsolete-api=glibc"
>      "--disable-failure-tokens"
> -  ] ++ lib.optionals (stdenv.hostPlatform.isMusl || stdenv.hostPlatform.libc == "bionic") [
> +  ] ++ lib.optionals (stdenv.hostPlatform.isMusl || stdenv.hostPlatform.libc == "bionic" || lib.hasInfix "-march=native" stdenv.cc.NIX_CFLAGS_COMPILE) [
>      "--disable-werror"

IMO this should be made unconditional, Werror's for us are annoyances
 
 @mweinelt
