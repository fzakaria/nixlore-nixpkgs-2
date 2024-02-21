From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Wed, 21 Feb 2024 01:02:48 +0000
Message-ID: <179406.rc1496736861@nixpkgs.nixlore.dev>
In-Reply-To: <179406.patch.80703c4155cf@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev> <179406.patch.80703c4155cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#discussion_r1496736861
X-GitHub-Login: l0b0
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

Any particular reason to [disable internal libs](https://gdal.org/development/building_from_source.html#cmdoption-arg-GDAL_USE_INTERNAL_LIBS)? To avoid vendoring? Could this be the reason [LERC compression is currently unavailable](https://github.com/NixOS/nixpkgs/issues/238882)?
