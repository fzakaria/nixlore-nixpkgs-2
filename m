From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: allow version override
Date: Mon, 30 Jan 2023 16:47:52 +0000
Message-ID: <211149.rc1090884041@nixpkgs.nixlore.dev>
In-Reply-To: <211149.patch.39341af6b0e7@nixpkgs.nixlore.dev>
References: <211149@nixpkgs.nixlore.dev> <211149.patch.39341af6b0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211149#discussion_r1090884041
X-GitHub-Login: SuperSandro2000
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

We could combine those into a single version number and pick it apart with lib.versions otherwise we have 3 version variables where 2 contain parts and the third is joined with r which is not typical for nixpkgs.
