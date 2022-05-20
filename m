From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Fri, 20 May 2022 12:16:31 +0000
Message-ID: <172299.rc878082815@nixpkgs.nixlore.dev>
In-Reply-To: <172299.rc872506657@nixpkgs.nixlore.dev>
References: <172299@nixpkgs.nixlore.dev> <172299.rc872506657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299#discussion_r878082815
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

> The only con would be if they all need to be reverted in one go, which is highly unlikely.

If SDL_compat does not work on some system combination which you didn't test but is highly popular then they all would need to be reverted if the problem is not easily fixable. I don't believe that this is highly unlikely but also not very likely. 

> But for what reason?

That you know that the change was treewide and not necessarily every application was tested because it should universally work. It makes reverting, cherry-picking and iterating on it easier and you can't easily miss one commit when reverting. ofborg is not perfect and will not catch every error.
