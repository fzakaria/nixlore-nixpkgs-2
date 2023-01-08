From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Sun, 08 Jan 2023 23:56:11 +0000
Message-ID: <209325.rc1064223409@nixpkgs.nixlore.dev>
In-Reply-To: <209325@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1064223409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
> @@ -1,8 +1,9 @@
>  { config, lib, pkgs, ... }:
>  
> -with lib;
> -
>  let
> +  inherit (lib)
> +    literalExpression mdDoc mkIf mkMerge mkOption mkRenamedOptionModule types;

IMO this is not an improvement over just prefixing things with ``lib.`` or using ``with lib`` more locally.
