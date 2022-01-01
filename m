From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: disable glx on darwin by default
Date: Sat, 01 Jan 2022 22:32:04 +0000
Message-ID: <152995.rc777144211@nixpkgs.nixlore.dev>
In-Reply-To: <152995.rc777111748@nixpkgs.nixlore.dev>
References: <152995@nixpkgs.nixlore.dev> <152995.rc777111748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152995#discussion_r777144211
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
> @@ -40,18 +40,18 @@ stdenv.mkDerivation (rec {
> [...]
>      OpenGL
>    ];
>  
>    mesonFlags = [
>      "-Dtests=${if doCheck then "true" else "false"}"
> -  ]
> -  ++ optional stdenv.isDarwin "-Dglx=yes";
> +    "-Dglx=${if stdenv.isDarwin then "no" else "yes"}"

We are passing the `libGL`, so it would make sense to expect GLX extensions to be available.
