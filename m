From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Fri, 13 Oct 2023 11:14:45 +0000
Message-ID: <260006.rc1358124764@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1358082689@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1358082689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1358124764
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,885 +1,659 @@
> -{ config, lib, pkgs, ... }:
> -
> -with lib;
> +{ options, config, pkgs, lib, ... }:
>  let
> -  cfg = config.services.prosody;
> +  inherit (lib) mkChangedOptionModule mkDefault mkEnableOption mkForce mkIf mkMerge mkOption mkRenamedOptionModule;
> +  inherit (lib) all any attrValues boolToString concatStringsSep filterAttrs genAttrs hasPrefix listToAttrs literalExpression mapAttrsToList mdDoc optionals optionalAttrs optionalString types unique;

Yeah I'm not sure what to say here. Apparently there is a push to stop using `with lib;` I'm told, and in principle agree with... but this solution is also understandable because without a great LSP server to remind you this ends up with cruft after time. Using `lib.` everywhere is super annoying.

What is your preference?
