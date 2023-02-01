From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: allow version override
Date: Wed, 01 Feb 2023 23:01:20 +0000
Message-ID: <211149.rc1093822603@nixpkgs.nixlore.dev>
In-Reply-To: <211149.rc1090884041@nixpkgs.nixlore.dev>
References: <211149@nixpkgs.nixlore.dev> <211149.rc1090884041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211149#discussion_r1093822603
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
> @@ -1,12 +1,13 @@
>  { lib, stdenv, fetchurl, bash, jre }:
> -let
> +
> +stdenv.mkDerivation rec {
>    mcVersion = "1.19.3";

Thanks, I didn't know about `lib.versions`.
