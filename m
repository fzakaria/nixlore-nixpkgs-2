From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Sun, 16 Jul 2023 22:15:12 +0000
Message-ID: <243071.rc1264755078@nixpkgs.nixlore.dev>
In-Reply-To: <243071.rc1264417012@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev> <243071.rc1264417012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#discussion_r1264755078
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

Ahhh sorry, you've added it in indi-firmware which actually fixes the issue much more elegantly. Should have checked first. Have changed it according to your suggestion! :)
