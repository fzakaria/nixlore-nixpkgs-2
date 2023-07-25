From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthesia: init at 10.9
Date: Tue, 25 Jul 2023 07:46:47 +0000
Message-ID: <245088.rc1273137023@nixpkgs.nixlore.dev>
In-Reply-To: <245088.r1544843823@nixpkgs.nixlore.dev>
References: <245088@nixpkgs.nixlore.dev> <245088.r1544843823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245088#discussion_r1273137023
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/synthesia/default.nix b/pkgs/games/synthesia/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    export WINEARCH=win64
> +    export WINEPREFIX="''${SYNTHESIA_HOME:-"''${XDG_DATA_HOME:-"''${HOME}/.local/share"}/${pname}"}/wine"
> +    export WINEDLLOVERRIDES="mscoree=" # disable mono
> +    if [ ! -d "$WINEPREFIX" ] ; then
> +      mkdir -p "$WINEPREFIX"
> +      wine ${src} /S
> +    fi
> +    wine "$WINEPREFIX/drive_c/Program Files (x86)/Synthesia/Synthesia.exe"

@ners Might be better to reference the wine derivation directly here, rather than setting the PATH variable.
