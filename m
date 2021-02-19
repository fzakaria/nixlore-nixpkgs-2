From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: init at 1.5.12
Date: Fri, 19 Feb 2021 13:16:14 +0000
Message-ID: <113620.rc579176661@nixpkgs.nixlore.dev>
In-Reply-To: <113620.patch.c026da405631@nixpkgs.nixlore.dev>
References: <113620@nixpkgs.nixlore.dev> <113620.patch.c026da405631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113620#discussion_r579176661
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
> @@ -0,0 +1,247 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.borgmatic;
> +  cfgfile = pkgs.writeText "config.yaml" (builtins.toJSON (recursiveUpdate {

I would highly recommend reading through the [freeform module section](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules) of the manual. You can take a look at [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#detailed-design) for some background on this section.
