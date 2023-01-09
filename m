From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Mon, 09 Jan 2023 00:27:29 +0000
Message-ID: <209325.rc1064227702@nixpkgs.nixlore.dev>
In-Reply-To: <209325.rc1064223409@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.rc1064223409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1064227702
X-GitHub-Login: AndersonTorres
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

At this first moment I am more interested in make the expressions compile. More cosmetic modifications can be done later.
