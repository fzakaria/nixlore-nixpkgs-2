From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 1.0.4
Date: Sat, 08 Jan 2022 23:41:57 +0000
Message-ID: <154051.rc780717963@nixpkgs.nixlore.dev>
In-Reply-To: <154051.rc780710696@nixpkgs.nixlore.dev>
References: <154051@nixpkgs.nixlore.dev> <154051.rc780710696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154051#discussion_r780717963
X-GitHub-Login: starcraft66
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

My bad, forgot to remove this workaround!
