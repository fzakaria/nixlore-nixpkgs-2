From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Mon, 17 Jul 2023 17:50:25 +0000
Message-ID: <243071.rc1265711941@nixpkgs.nixlore.dev>
In-Reply-To: <243071.patch.432849543039@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev> <243071.patch.432849543039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#discussion_r1265711941
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
> @@ -32,23 +35,23 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      indilib libnova curl cfitsio libusb1 zlib boost gsl gpsd
> -    libjpeg libgphoto2 libraw libftdi1 libdc1394 ffmpeg fftw
> +    libjpeg libgphoto2 libraw.dev libraw.lib libftdi1 libdc1394 ffmpeg fftw

I think there is no change necessary here. If I understand `mkDerivation` correctly, then for each item in `buildInputs`, the `dev` output is used automatically (if present) and `libraw.dev` already includes `libraw.lib` (it has a propagated build input to `libraw.lib`).

```suggestion
    libjpeg libgphoto2 libraw libftdi1 libdc1394 ffmpeg fftw
```
