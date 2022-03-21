From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 21:47:11 +0000
Message-ID: <165151.rc831570446@nixpkgs.nixlore.dev>
In-Reply-To: <165151.rc831559882@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.rc831559882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831570446
X-GitHub-Login: vtuan10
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

Yes I had the same doubts, which is why I made this configurable:
- By default `flashDevice` is `null`. Flashing does not happen here if you just install the firmware. You have to actively override the `flashDevice`. You have to override it anyways if you don't want to use the klipper service.
- The main intended usage is via the klipper service: Defining `services.klipper.firmware.mcu.firmwareConfig` will build the firmware but not flash it. But if you want to flash the firmware on rebuilds, you can enable it via `services.klipper.firmware.mcu.enableFlashing = true`. 

With this, I think everyone will be happy. I personally consider the automatic flashing, as my microcontroller is also part of the build process.
