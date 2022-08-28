From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sun, 28 Aug 2022 21:14:57 +0000
Message-ID: <188273.rc956782729@nixpkgs.nixlore.dev>
In-Reply-To: <188273.patch.849c40b5f507@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev> <188273.patch.849c40b5f507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r956782729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -102,12 +138,18 @@ in
> [...]
>        {
> -        assertion = foldl (a: b: a && b) true (mapAttrsToList (mcu: _: mcu != null -> (hasAttrByPath [ "${mcu}" "serial" ] cfg.settings)) cfg.firmwares);
> +        assertion = cfg.settings != null -> foldl (a: b: a && b) true (mapAttrsToList (mcu: _: mcu != null -> (hasAttrByPath [ "${mcu}" "serial" ] cfg.settings)) cfg.firmwares);
>          message = "Option klipper.settings.$mcu.serial must be set when klipper.firmware.$mcu is specified";
>        }
> +      {
> +        assertion = (cfg.configFile != null) != (cfg.settings != null);
> +        message = "You need to either specify klipper.settings or klipper.defaultConfig.";

Please use the full config names.
