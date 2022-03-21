From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 22:14:00 +0000
Message-ID: <165151.rc831585937@nixpkgs.nixlore.dev>
In-Reply-To: <165151.patch.b391d98a7103@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.patch.b391d98a7103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831585937
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -83,6 +101,10 @@ in
>          assertion = cfg.user != null -> cfg.group != null;
>          message = "Option klipper.group is not set when a user is specified.";
>        }
> +      {
> +        assertion = foldl (a: b: a && b) true (mapAttrsToList (mcu: _: mcu != null -> (hasAttrByPath [ "${mcu}" "serial" ] cfg.settings)) cfg.firmware);
> +        message = "Option klipper.settings.$mcu.serial is not set when klipper.firmware.$mcu is specified";

```suggestion
        message = "Option klipper.settings.$mcu.serial must be set when klipper.firmware.$mcu is specified";
```
