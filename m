From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pillow: 8.2.0 -> 8.3.1
Date: Tue, 06 Jul 2021 19:15:07 +0000
Message-ID: <128936.c875017120@nixpkgs.nixlore.dev>
In-Reply-To: <128936@nixpkgs.nixlore.dev>
References: <128936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128936#issuecomment-875017120
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > getxmp() was added in Pillow 8.2.0. It will now use defusedxml instead. If the dependency is not present, an empty dictionary will be returned and a warning raised.
> 
> We should also add defusedxml in this update.
> 
> ```diff
> diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
> index 0f747a8d73e..c6435ef444e 100644
> --- a/pkgs/development/python-modules/pillow/default.nix
> +++ b/pkgs/development/python-modules/pillow/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
> -, olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
> +, defusedxml, olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
>  , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
>  }@args:
>  
> diff --git a/pkgs/development/python-modules/pillow/generic.nix b/pkgs/development/python-modules/pillow/generic.nix
> index 64ae9189559..3e33f1a8aa0 100644
> --- a/pkgs/development/python-modules/pillow/generic.nix
> +++ b/pkgs/development/python-modules/pillow/generic.nix
> @@ -31,7 +31,8 @@ buildPythonPackage rec {
>      "test_custom_metadata"
>    ];
>  
> -  propagatedBuildInputs = [ olefile ];
> +  propagatedBuildInputs = [ olefile ]
> +    ++ lib.optionals (lib.versionAtLeast version "8.2.0") [ defusedxml ];
>  
>    checkInputs = [ pytestCheckHook pyroma numpy ];
>  
> ```

Thank you!
```
│python3.8-Pillow> ==== 2476 passed, 152 skipped, 3 xfailed, 1 xpassed, 14 warnings in 30.97s =====
```
