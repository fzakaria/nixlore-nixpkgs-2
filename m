From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 23:37:15 +0000
Message-ID: <165151.rc831625309@nixpkgs.nixlore.dev>
In-Reply-To: <165151.rc831559882@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.rc831559882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831625309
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

I absolutely understand you concerns. By default the `flashing.enable` option is off and the description of the option has a big `WARNING`. In all cases without intention the nix-build will not flash anything. Hopefully we can leave this option.

One of my main motivation for having it in Nix build is because of the flashing process of Klipper. Various firmwares require additional tools like `bossac` or `hidflash`. Klipper actually builds them when you flash 😅 .
It is really difficult in Nix to move this flashing outside of the Nix build. That is also the reason the `klipper-flash` script does not support some boards. Additionally, klipper actually copy pasted those tools into its own repository and uses them there with hardcoded paths 😅 
So to flash outside of buildprocess for those various boards, you have to heavily modify the Klipper source which is in the Nix store and readonly. This is where the `klipper-flash` script comes in. It only supports some firmwares but can be called whenever you want. The "normal" workflow should be to *not* enable the `flashing.enable` option and just use `klipper-flash` (if your firmware is supported) otherwise, enable the option and disable it after Nix build...

Regarding your suggestion: 
1. I think this is done. 
2. I'm unsure what you mean here. Should I create an additional `oneshot` systemd unit for flashing? That would just start and then would have the same effect as "uncontrollably" flashing on Nix build. Or how would I set it to `disabled` state by default so I can trigger it manually? 
The current `klipper-flash` script can be called as well whenever a user wants and would achieve the same?
