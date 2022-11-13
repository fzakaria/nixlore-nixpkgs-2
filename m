From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Sun, 13 Nov 2022 02:02:07 +0000
Message-ID: <200914.rc1020828803@nixpkgs.nixlore.dev>
In-Reply-To: <200914.rc1020822705@nixpkgs.nixlore.dev>
References: <200914@nixpkgs.nixlore.dev> <200914.rc1020822705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200914#discussion_r1020828803
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -55,11 +54,13 @@
> [...]
>  , dvdnavSupport      ? stdenv.isLinux, libdvdnav
> +, dvdbinSupport      ? stdenv.isLinux
>  , jackaudioSupport   ? false,          libjack2
>  , javascriptSupport  ? true,           mujs
>  , libpngSupport      ? true,           libpng
>  , openalSupport      ? true,           openalSoft
>  , pulseSupport       ? config.pulseaudio or stdenv.isLinux, libpulseaudio
> +, pipewireSupport    ? config.pulseaudio or stdenv.isLinux, pipewire

Should be just `stdenv.isLinux`.
