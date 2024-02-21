From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Wed, 21 Feb 2024 20:10:17 +0000
Message-ID: <179406.rc1498241269@nixpkgs.nixlore.dev>
In-Reply-To: <179406.rc1496736861@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev> <179406.rc1496736861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#discussion_r1498241269
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -1,84 +1,149 @@
> [...]
> +    python3.pkgs.setuptools
> +    python3.pkgs.wrapPython
> +    swig
> +  ];
>  
> -  nativeBuildInputs = [ autoreconfHook pkg-config unzip ];
> +  cmakeFlags = [
> +    "-DGDAL_USE_INTERNAL_LIBS=OFF"

> To avoid vendoring?

This. It's hard enough to stay on top of all the libs that need security updates in nixpkgs without libraries hiding their own versions all over the place (which they frequently neglect for years)
