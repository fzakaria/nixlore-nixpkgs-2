From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Tue, 13 Sep 2022 01:50:33 +0000
Message-ID: <188273.rc969066819@nixpkgs.nixlore.dev>
In-Reply-To: <188273.patch.849c40b5f507@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev> <188273.patch.849c40b5f507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r969066819
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -95,19 +123,25 @@ in
> [...]
> -        assertion = foldl (a: b: a && b) true (mapAttrsToList (mcu: _: mcu != null -> (hasAttrByPath [ "${mcu}" "serial" ] cfg.settings)) cfg.firmwares);
> -        message = "Option klipper.settings.$mcu.serial must be set when klipper.firmware.$mcu is specified";
> +        assertion = cfg.settings != null -> foldl (a: b: a && b) true (mapAttrsToList (mcu: _: mcu != null -> (hasAttrByPath [ "${mcu}" "serial" ] cfg.settings)) cfg.firmwares);
> +        message = "Option services.klipper.settings.$mcu.serial must be set when settings.klipper.firmware.$mcu is specified";
> +      }
> +      {
> +        assertion = (cfg.configFile != null) != (cfg.settings != null);
> +        message = "You need to either specify services.klipper.settings or serivces.klipper.defaultConfig.";

```suggestion
        message = "You need to either specify services.klipper.settings or services.klipper.defaultConfig.";
```
