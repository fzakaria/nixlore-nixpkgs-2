From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Wed, 28 Apr 2021 01:50:12 +0000
Message-ID: <120568.rc621748680@nixpkgs.nixlore.dev>
In-Reply-To: <120568.rc621731828@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.rc621731828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r621748680
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -0,0 +1,97 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.adguardhome;
> +
> +  args = concatStringsSep " " ([

Yes, but this allows them to be set the first time the service is run. It would also allow the addition of an `openFirewall` option, at least for the web interface. Creating a stub config file if you want a different port or host on the first run is a pain - the program will fail if many options aren't specified, in my opinion it's best left to manage and generated the config file itself.

In the case that the command line and config file disagree, the command like takes precedence and will overwrite the values in the config file.
