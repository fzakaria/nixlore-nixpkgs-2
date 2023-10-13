From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Fri, 13 Oct 2023 11:16:20 +0000
Message-ID: <260006.rc1358126136@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1358084216@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1358084216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1358126136
X-GitHub-Login: aanderse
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

Yes that is why. What is `cfgX` denoting that `config'` isn't? I think these are just two conventions?
