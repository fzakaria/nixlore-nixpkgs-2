From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Tue, 15 Nov 2022 23:22:18 +0000
Message-ID: <179406.rc1023352790@nixpkgs.nixlore.dev>
In-Reply-To: <179406.patch.189a229b6d40@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev> <179406.patch.189a229b6d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#discussion_r1023352790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
> @@ -60,16 +70,72 @@ buildPythonPackage rec {
> [...]
>  
>    propagatedBuildInputs = [ pillow pycairo ];
>  
> +  configureFlags = [
> +    "XMLPARSER=libxml2"
> +  ];
> +
> +  disabled = isPyPy;

Normally we place disabled near the top.
