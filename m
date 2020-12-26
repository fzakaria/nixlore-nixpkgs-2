From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] raspberrypi: update firmware, linux, tools to latest (~2020-12-01)
Date: Sat, 26 Dec 2020 16:08:32 +0000
Message-ID: <107637.rc549006927@nixpkgs.nixlore.dev>
In-Reply-To: <107637.patch.5deb8afdd165@nixpkgs.nixlore.dev>
References: <107637@nixpkgs.nixlore.dev> <107637.patch.5deb8afdd165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107637#discussion_r549006927
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/rpiboot/unstable.nix b/pkgs/development/misc/rpiboot/unstable.nix
> @@ -26,11 +24,11 @@ in stdenv.mkDerivation {
> [...]
>      homepage = "https://github.com/raspberrypi/usbboot";
>      description = "Utility to boot a Raspberry Pi CM/CM3/Zero over USB";
> -    maintainers = [ stdenv.lib.maintainers.cartr ];
> -    license = stdenv.lib.licenses.asl20;
> -    platforms = stdenv.lib.platforms.unix;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ cartr ];
> +    platforms = [ "aarch64-linux" "armv7l-linux" "armv6l-linux" ];

This technically builds on regular Linux, but it's really targeted at ARM devices/the Pi, so I think this is reasonable.
https://github.com/raspberrypi/usbboot/blob/d3760e119385a179765f43a50a8e051a44127c25/Readme.md#building
