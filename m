From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Tue, 22 Mar 2022 09:58:31 +0000
Message-ID: <165151.rc831983298@nixpkgs.nixlore.dev>
In-Reply-To: <165151.rc831559882@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.rc831559882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831983298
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

This sounds reasonable!
I will remove the `flashing.enable` setting, but is a second service or some kind of service involvement really necessary? I mean just calling `klipper-flash-mcu` does the job currently as well.
