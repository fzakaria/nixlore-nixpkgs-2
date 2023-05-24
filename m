From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry-server: Fix
Date: Wed, 24 May 2023 15:56:22 +0000
Message-ID: <233837.rc1204434459@nixpkgs.nixlore.dev>
In-Reply-To: <233837.rc1204376483@nixpkgs.nixlore.dev>
References: <233837@nixpkgs.nixlore.dev> <233837.rc1204376483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233837#discussion_r1204434459
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -202,7 +202,6 @@ stdenv.mkDerivation rec {
>        --set ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib/'' + optionalString enableWayland '' \
>        --set SDL_VIDEODRIVER wayland \
>        --set SDL_VIDEO_WAYLAND_WMCLASS Mindustry
> -    '' + ''

Ah, you're right.

Here's lets simplify this by just making separate server & client install hooks.  Then each one is easy to read & maintain, without need for nested conditional string concatenation.
