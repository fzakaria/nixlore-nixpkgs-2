From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to qgis and grass packaging, introduce qgis-ltr derivation (revised)
Date: Tue, 25 Jan 2022 18:47:11 +0000
Message-ID: <156747.rc792020454@nixpkgs.nixlore.dev>
In-Reply-To: <156747.patch.1226fe23c5df@nixpkgs.nixlore.dev>
References: <156747@nixpkgs.nixlore.dev> <156747.patch.1226fe23c5df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156747#discussion_r792020454
X-GitHub-Login: jonringer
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

```suggestion
    --set GRASS_PYTHON ${python3Packages.python.interpreter} \
```

```
nix-repl> python3.interpreter
"/nix/store/dn4fwp0yx6nsa85cr20cwvdmg64xwmcy-python3-3.9.9/bin/python3.9"
```
