From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation: 2.0.1a -> 2.12.0.rp-dev
Date: Sun, 23 Jul 2023 19:20:15 +0000
Message-ID: <245067.rc1271546280@nixpkgs.nixlore.dev>
In-Reply-To: <245067.patch.3cd3df9d2baa@nixpkgs.nixlore.dev>
References: <245067@nixpkgs.nixlore.dev> <245067.patch.3cd3df9d2baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245067#discussion_r1271546280
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/emulationstation/default.nix b/pkgs/applications/emulators/emulationstation/default.nix
> @@ -1,34 +1,72 @@
> -{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, curl, boost, eigen
> -, freeimage, freetype, libGLU, libGL, SDL2, alsa-lib, libarchive
> -, fetchpatch }:
> +{ lib

The typical order is
- lib
- stdenv
- fetchers (asciibetical)
- all the rest (asciibetical)

No, this is not documented and no, not everyone aggrees with this, but it is the easiest way of reducing the diff sizes.
