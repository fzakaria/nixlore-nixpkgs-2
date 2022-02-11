From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Fri, 11 Feb 2022 11:27:00 +0000
Message-ID: <159187.rc804565337@nixpkgs.nixlore.dev>
In-Reply-To: <159187.patch.c132bfaa19ea@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev> <159187.patch.c132bfaa19ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#discussion_r804565337
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -102,7 +97,11 @@ let
>    '';
>  
>    paths = sortProperties (attrValues (filterAttrs (_: pathOpts: pathOpts.enable) cfg.paths));
> -  configFile = pkgs.writeText "logrotate.conf" (concatStringsSep "\n" ((map mkConf paths) ++ [ cfg.extraConfig ]));
> +  configFile = pkgs.writeText "logrotate.conf" (
> +    concatStringsSep "\n" (
> +      [ "missingok" "notifempty" cfg.extraConfig ] ++ (map mkConf paths)

Good to know these are set by default :eyes:
