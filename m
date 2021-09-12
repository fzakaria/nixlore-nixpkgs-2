From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakespasm: add SDL2 support; add Darwin support
Date: Sun, 12 Sep 2021 12:18:28 +0000
Message-ID: <128669.rc706829104@nixpkgs.nixlore.dev>
In-Reply-To: <128669.patch.6ab2033765f4@nixpkgs.nixlore.dev>
References: <128669@nixpkgs.nixlore.dev> <128669.patch.6ab2033765f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128669#discussion_r706829104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
> @@ -14,10 +26,22 @@ stdenv.mkDerivation rec {
> [...]
> +  # NOTE: for macOS, we're using generic Makefile instead of Makefile.darwin, since we are not going to build an app bundle.
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace Makefile --replace "-lGL" "${lib.concatMapStringsSep " " (e: "-Wl,-framework,${e}") macFrameworkNames}"
> +  '' + lib.optionalString (useSDL2 && stdenv.isDarwin) ''
> +    # SDL 2.x does not replace main() and since we're not going to build an app bundle for macOS, then there is no launcher to call SDL_main.
> +    substituteInPlace main_sdl.c --replace "#define main SDL_main" ""
> +  '' + lib.optionalString useSDL2 ''
> +    substituteInPlace Makefile --replace "sdl-config" "sdl2-config"

This can be patched unconditionally.
