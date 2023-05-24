From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry-server: Fix
Date: Wed, 24 May 2023 15:20:53 +0000
Message-ID: <233837.rc1204376483@nixpkgs.nixlore.dev>
In-Reply-To: <233837.patch.dfdb06dad356@nixpkgs.nixlore.dev>
References: <233837@nixpkgs.nixlore.dev> <233837.patch.dfdb06dad356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233837#discussion_r1204376483
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -202,7 +202,6 @@ stdenv.mkDerivation rec {
>        --set ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib/'' + optionalString enableWayland '' \
>        --set SDL_VIDEODRIVER wayland \
>        --set SDL_VIDEO_WAYLAND_WMCLASS Mindustry
> -    '' + ''

Oh, oops. No, this isn't quite right either; it makes all the subsequent code conditional on `enableWayland` and not on `enableClient` as intended. We should instead insert an open paren after `enableClient` on line 196 and close paren after the close quote on line 218, I think.
