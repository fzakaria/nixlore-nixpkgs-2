From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Mon, 23 Jan 2023 22:16:43 +0000
Message-ID: <209325.rc1084628065@nixpkgs.nixlore.dev>
In-Reply-To: <209325.rc1064223409@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.rc1064223409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1084628065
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

> And it is depressing to look at `meta = with pkgs.lib.maintainers; { maintainers = []; };`. Such a heavy machinery to empty lists?

It is empty to convey that the package needs a maintainer.
