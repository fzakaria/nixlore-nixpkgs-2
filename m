From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add support for disabling plugins
Date: Thu, 11 Feb 2021 08:02:29 +0000
Message-ID: <112493.rc574305522@nixpkgs.nixlore.dev>
In-Reply-To: <112493.patch.fe109b7b2998@nixpkgs.nixlore.dev>
References: <112493@nixpkgs.nixlore.dev> <112493.patch.fe109b7b2998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112493#discussion_r574305522
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -1,12 +1,34 @@
>  { config, lib, pkgs, ... }:
> -
> -with lib;
> -
>  let
>    cfg = config.hardware.bluetooth;
> -  bluez-bluetooth = cfg.package;
> +  package = getBin cfg.package;

`getBin` is currently doing nothing (because bluez doesn't have multiple outputs), but if it were I think it could break the loading of systemd, udev and dbus files below. Or are these guaranteed to be in the `.bin` output?
