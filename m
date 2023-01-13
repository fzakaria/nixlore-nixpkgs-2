From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:46:07 +0000
Message-ID: <209325.rc1069396407@nixpkgs.nixlore.dev>
In-Reply-To: <209325.r1247568821@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.r1247568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069396407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/redis.nix b/nixos/tests/redis.nix
> @@ -1,14 +1,13 @@
> [...]
>  
>    nodes = {
>      machine =
> -      { pkgs, lib, ... }: with lib;
> -
> +      { pkgs, lib, ... }: let
> +        inherit (lib) listToAttrs nameValuePair;
> +      in

I suggest to either prefix the functions with ``lib.`` or move the with lib to the function.
