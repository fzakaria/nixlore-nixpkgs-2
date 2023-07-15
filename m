From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Sat, 15 Jul 2023 13:32:25 +0000
Message-ID: <243071.rc1264417012@nixpkgs.nixlore.dev>
In-Reply-To: <243071.patch.432849543039@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev> <243071.patch.432849543039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#discussion_r1264417012
X-GitHub-Login: panicgh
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

If you used `autoPatchelfHook`, the RUNPATH of the precompiled libraries would be automatically fixed (or build error if the dependency cannot be resolved). As a result, you wouldn't need most of the additional buildInputs nor the patches for linking with udev etc.
