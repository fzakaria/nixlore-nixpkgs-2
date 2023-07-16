From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Sun, 16 Jul 2023 20:23:54 +0000
Message-ID: <243071.rc1264742498@nixpkgs.nixlore.dev>
In-Reply-To: <243071.rc1264417012@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev> <243071.rc1264417012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#discussion_r1264742498
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
> @@ -28,27 +32,32 @@ stdenv.mkDerivation rec {
> [...]
> -    libjpeg libgphoto2 libraw libftdi1 libdc1394 ffmpeg fftw
> +    libjpeg libgphoto2 libraw.dev libraw.lib libftdi1 libdc1394 ffmpeg fftw
> +    limesuite libraw1394 udev
>    ] ++ lib.optionals withFirmware [
>      firmware
>    ];
>  
> +  patches = [

I had the same idea and I've tried with patchelf and autoPatchelfHook. autoPatchelfHook for some reasons unknown to me just skips the problematic Atik and PlayerOne drivers and manually applying patchelf and adding the rpath leads to the obscure situation that `libudev.so.1` and the others are referenced once but not found and appear a **second** time and are found. Tried multiple versions, none worked. :grimacing:
