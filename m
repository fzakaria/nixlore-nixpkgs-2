From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Tue, 16 Jul 2024 11:53:06 +0000
Message-ID: <219942.rc1679257330@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1679257330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
> @@ -0,0 +1,225 @@
> +{ config, lib, pkgs, ... }:
> +let
> +  cfg = config.services.druid;
> +  inherit (lib) concatStrings concatStringsSep mapAttrsToList concatMap attrByPath
> +    mkIf mkMerge mkEnableOption mkOption concatMapStringsSep types mkPackageOption;
> +  druidServiceOption = serviceName: {
> +    enable = mkEnableOption (serviceName);

Also please place some new lines in this file. Otherwise it is near unreadable.
