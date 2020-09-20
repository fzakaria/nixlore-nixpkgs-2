From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pysdl2: fix build
Date: Sun, 20 Sep 2020 17:00:39 +0000
Message-ID: <98300.rc491710910@nixpkgs.nixlore.dev>
In-Reply-To: <98300.patch.c3066d3be25d@nixpkgs.nixlore.dev>
References: <98300@nixpkgs.nixlore.dev> <98300.patch.c3066d3be25d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98300#discussion_r491710910
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
> @@ -21,15 +21,15 @@ buildPythonPackage rec {
> [...]
> -      "DLL(\"SDL2_image\")" "DLL('${SDL2_image}/lib/libSDL2_image${stdenv.hostPlatform.extensions.sharedLibrary}')"
> +      "SDL2_image-path-from-nix" "${SDL2_image}/lib/libSDL2_image${stdenv.hostPlatform.extensions.sharedLibrary}"
>      substituteInPlace sdl2/sdlgfx.py --replace \
> -     "DLL(\"SDL2_gfx\")" "DLL('${SDL2_gfx}/lib/libSDL2_gfx${stdenv.hostPlatform.extensions.sharedLibrary}')"
> +      "SDL2_gfx-path-from-nix" "${SDL2_gfx}/lib/libSDL2_gfx${stdenv.hostPlatform.extensions.sharedLibrary}"
>      substituteInPlace sdl2/sdlmixer.py --replace \
> -     "DLL(\"SDL2_mixer\")" "DLL('${SDL2_mixer}/lib/libSDL2_mixer${stdenv.hostPlatform.extensions.sharedLibrary}')"
> +      "SDL2_mixer-path-from-nix" "${SDL2_mixer}/lib/libSDL2_mixer${stdenv.hostPlatform.extensions.sharedLibrary}"

we have a `substitueAll` utility that's usually meant for this type of large substitution

example:
https://github.com/NixOS/nixpkgs/pull/64551/commits/06960ac6a7b58af84aeccd208b663443b39a6600
