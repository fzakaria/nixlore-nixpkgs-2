From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] raspberrypi: update firmware, linux, tools to latest (~2020-12-01)
Date: Sun, 27 Dec 2020 14:39:21 +0000
Message-ID: <107637.rc549121125@nixpkgs.nixlore.dev>
In-Reply-To: <107637.rc549006927@nixpkgs.nixlore.dev>
References: <107637@nixpkgs.nixlore.dev> <107637.rc549006927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107637#discussion_r549121125
X-GitHub-Login: flokli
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

Isn't this a tool I could run on my workstation to "fastload" a raspberry Pi? If so, building it on `x86_64-linux` too would be appreciated ;-)
