From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Fri, 27 Oct 2023 17:05:33 +0000
Message-ID: <260580.rc1374841429@nixpkgs.nixlore.dev>
In-Reply-To: <260580.rc1372954873@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.rc1372954873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1374841429
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -1,111 +1,167 @@
> -{fetchurl, lib, stdenv, dpkg, makeWrapper,
> - alsa-lib, cups, curl, dbus, expat, fontconfig, freetype, glib, gst_all_1,
> - harfbuzz, libcap, libGL, libGLU, libpulseaudio, libxkbcommon, libxml2, libxslt,
> - nspr, nss, openssl_1_1, systemd, wayland, xorg, zlib, ...
> -}:
> -
> -stdenv.mkDerivation {
> +{ pkgs, lib, buildFHSEnv }:

Yeah, but in the end, `targetPkgs` is just called with the default `pkgs` as argument in https://github.com/NixOS/nixpkgs/blob/6722a8d3f9401652270abd8749fed6c8e6d478be/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix#L45C87-L45C87.
