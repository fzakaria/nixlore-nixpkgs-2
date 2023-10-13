From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Fri, 13 Oct 2023 10:29:02 +0000
Message-ID: <260006.rc1358084216@nixpkgs.nixlore.dev>
In-Reply-To: <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1358084216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,885 +1,659 @@
> [...]
> +{ options, config, pkgs, lib, ... }:
>  let
> -  cfg = config.services.prosody;
> +  inherit (lib) mkChangedOptionModule mkDefault mkEnableOption mkForce mkIf mkMerge mkOption mkRenamedOptionModule;
> +  inherit (lib) all any attrValues boolToString concatStringsSep filterAttrs genAttrs hasPrefix listToAttrs literalExpression mapAttrsToList mdDoc optionals optionalAttrs optionalString types unique;
>  
> -  sslOpts = { ... }: {
> +  config' = config;

This is so that we can access the top-level config inside of submodules? Maybe we can create cfgX instead? I didn't look into this compeltely.
