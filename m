From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-keyboard: 3.0.8 -> 3.0.9
Date: Wed, 12 Jan 2022 09:10:51 +0000
Message-ID: <154644.rc782851550@nixpkgs.nixlore.dev>
In-Reply-To: <154644.patch.42266754d645@nixpkgs.nixlore.dev>
References: <154644@nixpkgs.nixlore.dev> <154644.patch.42266754d645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154644#discussion_r782851550
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -24,7 +24,13 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
> -    description = "Full color keyboard driver for tuxedo computers laptops";
> +    description = "Keyboard and hardware I/O driver for TUXEDO Computers laptops";
> +    longDescription = ''
> +      This driver provides support for Fn keys, brightness/color/mode for most TUXEDO
> +      keyboards (except white backlight-only models).
> +
> +      Use the hardware.tuxedo-keyboard NixOS module to use this driver.

```suggestion
      Can be used with the "hardware.tuxedo-keyboard" NixOS module.
```

Since strictly speaking the module and package are distinct things and users could always just do

```
      boot.kernelModules = ["tuxedo_keyboard"];
      boot.extraModulePackages = [ boot.kernelPackages.tuxedo-keyboard ];
```
