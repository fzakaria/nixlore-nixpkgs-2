From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: optionally enable SDL2 frontend
Date: Sat, 11 Jun 2022 06:57:41 +0000
Message-ID: <177214.rc894987199@nixpkgs.nixlore.dev>
In-Reply-To: <177214.rc894917751@nixpkgs.nixlore.dev>
References: <177214@nixpkgs.nixlore.dev> <177214.rc894917751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177214#discussion_r894987199
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
> @@ -1,4 +1,8 @@
> -{ lib, stdenv, fetchFromGitHub, autoreconfHook, ncurses5 }:
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, ncurses5, SDL2, SDL2_image
> +, SDL2_sound, SDL2_mixer, SDL2_ttf,
> +# Override this to enable the SDL2 frontend for Angband, for instance:
> +# pkgs.angband.override { enableSdl2 = true; }.
> +enableSdl2 ? false }:

Sure, that makes sense! I didn't see any info on formatting/formatters used. Is there no such thing in use?
