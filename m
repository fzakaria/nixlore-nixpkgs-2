From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.fhs: load vendored steam libraries
Date: Wed, 08 Sep 2021 16:41:34 +0000
Message-ID: <120829.rc704594234@nixpkgs.nixlore.dev>
In-Reply-To: <120829.patch.857981495688@nixpkgs.nixlore.dev>
References: <120829@nixpkgs.nixlore.dev> <120829.patch.857981495688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120829#discussion_r704594234
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -47,7 +47,10 @@ let
>    ldPath = lib.optionals stdenv.is64bit [ "/lib64" ]
>    ++ [ "/lib32" ]
>    ++ map (x: "/steamrt/${steam-runtime-wrapped.arch}/" + x) steam-runtime-wrapped.libs
> -  ++ lib.optionals (steam-runtime-wrapped-i686 != null) (map (x: "/steamrt/${steam-runtime-wrapped-i686.arch}/" + x) steam-runtime-wrapped-i686.libs);
> +  ++ lib.optionals (steam-runtime-wrapped-i686 != null) (map (x: "/steamrt/${steam-runtime-wrapped-i686.arch}/" + x) steam-runtime-wrapped-i686.libs)
> +  # allows for steam play and other valve utilities to work
> +  ++ lib.optionals stdenv.is64bit [ "\${HOME}/.steam/steam/ubuntu12_64" ]
> +  ++ [ "\${HOME}/.steam/steam/ubuntu12_32" ];

It is not meant to be necessary to add these directories to the `LD_LIBRARY_PATH` before invoking Steam, and it might even break some games if you do. The parts of Steam that need these directories in their search path are meant to edit the `LD_LIBRARY_PATH` themselves. For example, `steam.sh` adds `ubuntu12_32` and `ubuntu12_32/panorama` to the `LD_LIBRARY_PATH` *for Steam itself* (look for `prepend our lib path` in `steam.sh`), but then Steam removes them from the `LD_LIBRARY_PATH` that it presents to games, so that games are not all forced to use Steam's bundled version of SDL2.
