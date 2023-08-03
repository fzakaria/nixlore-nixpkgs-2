From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add support for darwin
Date: Thu, 03 Aug 2023 05:44:44 +0000
Message-ID: <246898.rc1282672100@nixpkgs.nixlore.dev>
In-Reply-To: <246898.patch.7ed803a13605@nixpkgs.nixlore.dev>
References: <246898@nixpkgs.nixlore.dev> <246898.patch.7ed803a13605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246898#discussion_r1282672100
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -34,23 +41,35 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-RArg60S91YKp1Mt97a5JNfBEOf2cmuX4pK3VAx2WfqM=";
>    };
>  
> +  patches = lib.optional stdenv.isDarwin (fetchurl {

use `fetchpatch` or `fetchpatch2` instead
