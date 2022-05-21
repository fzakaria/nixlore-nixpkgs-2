From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Sat, 21 May 2022 08:53:48 +0000
Message-ID: <172299.rc878670858@nixpkgs.nixlore.dev>
In-Reply-To: <172299.rc872506657@nixpkgs.nixlore.dev>
References: <172299@nixpkgs.nixlore.dev> <172299.rc872506657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299#discussion_r878670858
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

 > If SDL_compat does not work on some system combination which you didn’t test but is highly popular then they all would need to be reverted if the problem is not easily fixable. I don’t believe that this is highly unlikely but also not very likely. 

Let me try to explain this in a different way. 

1. This tree-wide change should be done irrespectively of us choosing to include SDL_compat or not, let alone switch SDL over to use SDL_compat.
2. Some of these changes might be wrong. Not all, some. One example is a reference to SDL.out which has been replaced by getLib SDL.
3. We definitely don’t want to undo them all. Changing SDL.dev to getDev SDL is going to be fine and is in no way related to the change above.
4. These changes can be done in isolation. No eval errors as a consequence of not doing them all.

Maybe it’s my use of the word tree-wide that caused the confusion. 

 > That you know that the change was treewide and not necessarily every application was tested because it should universally work. It makes reverting, cherry-picking and iterating on it easier and you can’t easily miss one commit when reverting. ofborg is not perfect and will not catch every error. 

But we don’t want to revert them all. You would only want to revert the problematic ones (if any).
