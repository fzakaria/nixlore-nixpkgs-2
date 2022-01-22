From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 22 Jan 2022 20:22:53 +0000
Message-ID: <156113.rc790181452@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc790106218@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc790106218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r790181452
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -0,0 +1,119 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.rmfakecloud;
> +  serviceDataDir = "/var/lib/rmfakecloud";

> Other modules seem to be dropping options to set custom data directories because they are hard to manage when DynamicUser is used for the systemd service.

Yes, you are right, DynamicUser is problematic with existing directories...

I still find this annoying from the point that if `DATADIR` were to be set, the service would still create a useless `/var/lib/rmfakecloud` that will only be confusing. It doesn't bother me enough to block the MR because of that...
