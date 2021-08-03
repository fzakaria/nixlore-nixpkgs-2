From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add support for libsrt
Date: Tue, 03 Aug 2021 12:05:21 +0000
Message-ID: <120577.rc681694756@nixpkgs.nixlore.dev>
In-Reply-To: <120577.rc681612309@nixpkgs.nixlore.dev>
References: <120577@nixpkgs.nixlore.dev> <120577.rc681612309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120577#discussion_r681694756
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -171,7 +173,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      bzip2 fontconfig freetype gnutls libiconv lame libass libogg libssh libtheora
> -    libvorbis xz soxr x264 x265 xvidcore zlib libopus speex nv-codec-headers
> +    libvorbis xz soxr x264 x265 xvidcore zlib libopus speex srt nv-codec-headers

The idea would be that it isn't optional, because we're making this default. We could make it possible to override with an optional, but that could also be said of absolutely every single other `buildInput`, hence why every other `buildInput` is not `optional`. Instead, it's better to `overrideAttrs` on the entirety of `buildInputs` to make your changes since there are so many `buildInputs` that equate to removing/adding a feature.
