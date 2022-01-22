From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 22 Jan 2022 19:59:40 +0000
Message-ID: <156113.rc790179488@nixpkgs.nixlore.dev>
In-Reply-To: <156113.rc790106218@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.rc790106218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r790179488
X-GitHub-Login: pacien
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

Other modules seem to be dropping options to set custom data directories because they are hard to manage when `DynamicUser` is used for the systemd service.

The effective value can still be overridden by mounting another volume or directory to `/var/lib/private/rmfakecloud`, by altering the systemd service's option, and/or by setting `extraSettings.DATADIR` to some other path. The user is then responsible to deal with potential permission issues themselves.
