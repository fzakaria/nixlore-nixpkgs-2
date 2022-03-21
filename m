From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 22:22:21 +0000
Message-ID: <165151.rc831590285@nixpkgs.nixlore.dev>
In-Reply-To: <165151.rc831559882@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.rc831559882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831590285
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "KCONFIG_CONFIG=${firmwareConfig}"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp ./.config $out/config
> +    cp -r out/* $out
> +  '' + lib.optionalString (flashDevice != null) "make FLASH_DEVICE=${toString flashDevice} OUT=$out/ KCONFIG_CONFIG=$out/config flash";

Flashing a device inside of a Nix build is a hard no. Absolutely not.

The right way of doing this is:
1. Write a derivation for the firmware
2. Add a trigger to the systemd unit that calls the flashing command.
