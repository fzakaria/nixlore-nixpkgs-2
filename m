From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 3.1.0 -> unstable-2022-04-14
Date: Mon, 18 Jul 2022 14:25:03 +0000
Message-ID: <146039.rc923435768@nixpkgs.nixlore.dev>
In-Reply-To: <146039.rc923401867@nixpkgs.nixlore.dev>
References: <146039@nixpkgs.nixlore.dev> <146039.rc923401867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146039#discussion_r923435768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
> @@ -28,84 +45,64 @@ in stdenv.mkDerivation rec {
> [...]
> +  ];
>  
> -  preConfigure = ''
> -    patchShebangs ./configure
> +  # mapnik-config is currently not build with CMake. So we use the SCons for this one.
> +  preBuild = ''
> +    cd ..
> +    ${scons}/bin/scons utils/mapnik-config

Can we fix this when we send https://github.com/NixOS/nixpkgs/compare/6d76b47387dd183779e39f8433f08443bd4bb3a7..4e0c6386b64b158e29927c5d9472ead45f81b807 to staging?
