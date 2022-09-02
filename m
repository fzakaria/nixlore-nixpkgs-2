From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTux: explicitly link X libraries
Date: Fri, 02 Sep 2022 09:34:54 +0000
Message-ID: <188056.rc961489701@nixpkgs.nixlore.dev>
In-Reply-To: <188056.rc960453441@nixpkgs.nixlore.dev>
References: <188056@nixpkgs.nixlore.dev> <188056.rc960453441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188056#discussion_r961489701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/supertux/default.nix b/pkgs/games/supertux/default.nix
> @@ -1,7 +1,10 @@
> [...]
> -}:
> +{ lib, stdenv, fetchurl, cmake, pkg-config
> +, boost, curl
> +, SDL2, SDL2_image
> +, libSM, libXext
> +, libpng, freetype
> +, libGLU, libGL, glew, glm
> +, openal, libogg, libvorbis }:

We don't sort them into categories like this especially it is hard to agree what goes into what group and so. Usually we either sort everything alphabetical and put lib and stdenv in the beginning, sort them by *Inputs and there alphabetical or it is not sorted at all. What I suggested also works with the usual formatters, so it will be kept by the next person.

Also from a reviewing perspective I currently can't really know what package got added or removed unless I compare them one by one.
