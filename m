From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Thu, 19 May 2022 12:55:06 +0000
Message-ID: <172299.rc877019920@nixpkgs.nixlore.dev>
In-Reply-To: <172299.rc872506657@nixpkgs.nixlore.dev>
References: <172299@nixpkgs.nixlore.dev> <172299.rc872506657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299#discussion_r877019920
X-GitHub-Login: SuperSandro2000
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

> For any particular reason?

Treewide commits are always done in one and not spread across 17 commits.

> It's far easier to undo something when each change is its own commit and it's highly unlikely we would want to mass undo all of them.

This is one change. You can't revert one of the commits without triggering an eval error. Also it neither a risk nor breaking change.
