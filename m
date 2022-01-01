From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: disable glx on darwin by default
Date: Sat, 01 Jan 2022 14:04:45 +0000
Message-ID: <152995.rc777111748@nixpkgs.nixlore.dev>
In-Reply-To: <152995.patch.89b52294ebcc@nixpkgs.nixlore.dev>
References: <152995@nixpkgs.nixlore.dev> <152995.patch.89b52294ebcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152995#discussion_r777111748
X-GitHub-Login: erictapen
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

Why do you want to set `-Dglx=yes` on non-Darwin? Wouldn't be `optional stdenv.isDarwin "-Dglx=no";` be sufficient?
