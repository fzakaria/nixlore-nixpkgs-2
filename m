From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] cairo: 1.16.0 -> 1.18.0
Date: Tue, 26 Nov 2024 01:23:26 +0000
Message-ID: <257301.rc1857545513@nixpkgs.nixlore.dev>
In-Reply-To: <257301.patch.2c0a4f46b95c@nixpkgs.nixlore.dev>
References: <257301@nixpkgs.nixlore.dev> <257301.patch.2c0a4f46b95c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257301#discussion_r1857545513
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
> @@ -1,12 +1,8 @@
> -{ config, lib, stdenv, fetchurl, fetchpatch, pkg-config, libiconv
> -, libintl, expat, zlib, libpng, pixman, fontconfig, freetype
> -, x11Support? !stdenv.isDarwin, libXext, libXrender
> +{ lib, stdenv, fetchurl, fetchpatch, gtk-doc, meson, ninja, pkg-config, python3
> +, docbook_xsl, fontconfig, freetype, libpng, pixman, zlib
> +, x11Support? !stdenv.isDarwin || true, libXext, libXrender

Good observation, my instinct thinks this is an unintended change and `|| true` should be removed but tagging @NixOS/darwin-core for decision on disabling or enabling on darwin by default.
