From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overgrowth: init
Date: Mon, 26 Sep 2022 12:48:32 +0000
Message-ID: <170874.rc979991158@nixpkgs.nixlore.dev>
In-Reply-To: <170874.rc979750479@nixpkgs.nixlore.dev>
References: <170874@nixpkgs.nixlore.dev> <170874.rc979750479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170874#discussion_r979991158
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/overgrowth/default.nix b/pkgs/games/overgrowth/default.nix
> @@ -0,0 +1,55 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, makeDesktopItem
> +, libGL, libGLU, SDL2, SDL2_net, gtk2, glib, bzip2
> +, openal, libogg, libvorbis, libjpeg, freetype
> +, overgrowth-data ? "" }:

`AUX_DATA` is for the binary to know the path to the data, otherwise (e.g. empty or not found) it looks for the current work dir (i.e. what the desktop file does but in this case it's neither or both, so it's only there so people can copy it over user dir and edit to avoid rebuild the engine).
