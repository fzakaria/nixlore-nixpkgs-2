From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services/dolibarr: decouple nginx and let other web servers be used
Date: Tue, 13 Dec 2022 16:24:07 +0000
Message-ID: <205765.rc1047398714@nixpkgs.nixlore.dev>
In-Reply-To: <205765.patch.b19612cb24b6@nixpkgs.nixlore.dev>
References: <205765@nixpkgs.nixlore.dev> <205765.patch.b19612cb24b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205765#discussion_r1047398714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -1,11 +1,11 @@
>  { config, pkgs, lib, ... }:
>  let
> -  inherit (lib) any boolToString concatStringsSep isBool isString literalExpression mapAttrsToList mkDefault mkEnableOption mkIf mkOption optionalAttrs types;
> +  inherit (lib) any boolToString concatStringsSep isBool isString mapAttrsToList mkDefault mkEnableOption mkIf mkMerge mkOption optionalAttrs types;

We should just remove this then we don't need to maintain it either
