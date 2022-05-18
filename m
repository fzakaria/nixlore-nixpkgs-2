From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Wed, 18 May 2022 07:49:32 +0000
Message-ID: <172299.rc875577214@nixpkgs.nixlore.dev>
In-Reply-To: <172299.rc872506657@nixpkgs.nixlore.dev>
References: <172299@nixpkgs.nixlore.dev> <172299.rc872506657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299#discussion_r875577214
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_compat/default.nix b/pkgs/development/libraries/SDL_compat/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
> +, openglSupport ? libGLSupported
> +, libGL
> +, libGLU
> +}:
> +
> +let
> +  inherit (lib) optionals;

> It is less maintenance to just write out `lib.` instead of maintaining this list.

Ref our exchange on the LO PR, I'm leaving this in.
