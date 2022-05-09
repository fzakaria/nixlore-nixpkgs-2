From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srb2,srb2kart: init
Date: Mon, 09 May 2022 20:16:12 +0000
Message-ID: <170295.rc868411142@nixpkgs.nixlore.dev>
In-Reply-To: <170295.patch.9b2060f517b0@nixpkgs.nixlore.dev>
References: <170295@nixpkgs.nixlore.dev> <170295.patch.9b2060f517b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170295#discussion_r868411142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2kart/default.nix b/pkgs/games/srb2kart/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +  buildInputs = [
> +    SDL2
> +    # Adding the optional SDL2_mixer dependency results in an error:
> +    #   In file included from /build/source/src/sdl/mixer_sound.c:55:
> +    #   /nix/store/...-SDL2_mixer-2.0.4/include/SDL2/SDL_mixer.h:25:10:
> +    #     fatal error: SDL_stdinc.h: No such file or directory
> +    #     25 | #include "SDL_stdinc.h"
> +    #SDL2_mixer

That is a missing include flag in the Makefile/configure script of this software. I think it might assume that SDL mixer and SDL are in the same directory which is not the case for nixpkgs.
