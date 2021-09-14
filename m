From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.fhs: load vendored steam libraries
Date: Tue, 14 Sep 2021 14:51:35 +0000
Message-ID: <120829.rc708352586@nixpkgs.nixlore.dev>
In-Reply-To: <120829.rc704594234@nixpkgs.nixlore.dev>
References: <120829@nixpkgs.nixlore.dev> <120829.rc704594234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120829#discussion_r708352586
X-GitHub-Login: jonringer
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

Yea, I'm trying to come up with a ld cache solution... just can only work on this in my free time :/
