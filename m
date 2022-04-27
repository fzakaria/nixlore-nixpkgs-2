From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] feat: add support for the RaspberryPi CM4
Date: Wed, 27 Apr 2022 01:51:58 +0000
Message-ID: <170528.rc859306746@nixpkgs.nixlore.dev>
In-Reply-To: <170528.patch.aca45f8c678d@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev> <170528.patch.aca45f8c678d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528#discussion_r859306746
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix
> @@ -32,20 +32,19 @@ stdenv.mkDerivation {
> [...]
> -    for filename in firmware-nonfree/brcm/brcmfmac434??{,s}-sdio.*; do
> -      cp "$filename" "$out/lib/firmware/brcm"
> -    done
> +    cp -rv /build/firmware-nonfree/debian/config/brcm80211/. "$out/lib/firmware/"
>  
>      # Bluetooth firmware
> -    cp bluez-firmware/broadcom/*.hcd "$out/lib/firmware/brcm"
> +    cp -rv /build/bluez-firmware/broadcom/. "$out/lib/firmware/brcm"

```suggestion
    cp -rv $NIX_BUILD_TOP/bluez-firmware/broadcom/. "$out/lib/firmware/brcm"
```

(See other comment)
