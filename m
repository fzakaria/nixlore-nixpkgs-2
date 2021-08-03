From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add support for libsrt
Date: Tue, 03 Aug 2021 09:53:52 +0000
Message-ID: <120577.rc681612309@nixpkgs.nixlore.dev>
In-Reply-To: <120577.patch.065a8102c986@nixpkgs.nixlore.dev>
References: <120577@nixpkgs.nixlore.dev> <120577.patch.065a8102c986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120577#discussion_r681612309
X-GitHub-Login: wentasah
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

Shouldn't this be `optional (srt != null) srt`? I'm not sure.
