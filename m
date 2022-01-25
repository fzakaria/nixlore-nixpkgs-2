From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to qgis and grass packaging, introduce qgis-ltr derivation (revised)
Date: Tue, 25 Jan 2022 20:03:34 +0000
Message-ID: <156747.rc792076129@nixpkgs.nixlore.dev>
In-Reply-To: <156747.rc792020454@nixpkgs.nixlore.dev>
References: <156747@nixpkgs.nixlore.dev> <156747.rc792020454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156747#discussion_r792076129
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -79,18 +85,17 @@ stdenv.mkDerivation rec {
> [...]
> -  NIX_CFLAGS_COMPILE = "-DACCEPT_USE_OF_DEPRECATED_PROJ_API_H=1";
> -
>    postInstall = ''
> -    wrapProgram $out/bin/grass76 \
> +    wrapProgram $out/bin/grass78 \
>      --set PYTHONPATH $PYTHONPATH \
> -    --set GRASS_PYTHON ${python2Packages.python}/bin/${python2Packages.python.executable} \
> +    --set GRASS_PYTHON ${python3Packages.python}/bin/${python3Packages.python.executable} \

Fixed with f6c3edd.
