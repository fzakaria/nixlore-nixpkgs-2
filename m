From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyregion: skip failing tests
Date: Fri, 10 Feb 2023 20:37:03 +0000
Message-ID: <215426.rc1103219636@nixpkgs.nixlore.dev>
In-Reply-To: <215426.rc1101302950@nixpkgs.nixlore.dev>
References: <215426@nixpkgs.nixlore.dev> <215426.rc1101302950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215426#discussion_r1103219636
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyregion/default.nix b/pkgs/development/python-modules/pyregion/default.nix
> @@ -47,6 +47,11 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook pytest-astropy ];
>  
> +  disabledTests = [

`pyregion` version: 2.2.0, errors as:

> pyregion/__init__.py:15: in <module>
>     from .version import __version__
> E   ModuleNotFoundError: No module named 'pyregion.version'

https://github.com/astropy/pyregion/blob/main/pyregion/__init__.py

Any clue?
