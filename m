From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 1.0.4
Date: Sat, 08 Jan 2022 21:38:56 +0000
Message-ID: <154051.rc780710696@nixpkgs.nixlore.dev>
In-Reply-To: <154051.patch.f4ef264724d8@nixpkgs.nixlore.dev>
References: <154051@nixpkgs.nixlore.dev> <154051.patch.f4ef264724d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154051#discussion_r780710696
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
> @@ -23,34 +23,44 @@ in mkDerivation rec {
> [...]
>  
>      # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
> -    wrapProgram $out/bin/multimc \
> +    wrapProgram $out/bin/polymc \
>        --set GAME_LIBRARY_PATH /run/opengl-driver/lib:${libpath} \
> -      --prefix PATH : ${lib.makeBinPath [ xorg.xrandr ]}
> +      --prefix PATH : ${lib.makeBinPath [ xorg.xrandr ]} \
> +      --add-flags '-d "''${XDG_DATA_HOME-$HOME/.local/share}/polymc"'

PolyMC should work without this flag.
https://github.com/PolyMC/PolyMC/blob/1e51827ba3d986caa9e00871f538107ebe7b1419/launcher/Application.cpp#L307

```suggestion

```
