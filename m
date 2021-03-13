From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.Rtree: fix build
Date: Sat, 13 Mar 2021 02:25:34 +0000
Message-ID: <116128.rc593545194@nixpkgs.nixlore.dev>
In-Reply-To: <116128.patch.a063e7696635@nixpkgs.nixlore.dev>
References: <116128@nixpkgs.nixlore.dev> <116128.patch.a063e7696635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116128#discussion_r593545194
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Rtree/default.nix b/pkgs/development/python-modules/Rtree/default.nix
> @@ -12,13 +12,12 @@ buildPythonPackage rec {
> [...]
> +    substituteInPlace rtree/finder.py --replace \
>        "find_library('spatialindex_c')" "'${libspatialindex}/lib/libspatialindex_c${stdenv.hostPlatform.extensions.sharedLibrary}'"
>    '';
>  
> -  # Tests appear to be broken due to mysterious memory unsafe issues. See #36760
> -  doCheck = false;
> -  checkInputs = [ numpy ];
> +  checkInputs = [ numpy pytestCheckHook ];

Same reasoning as above.

```suggestion
  checkInputs = [
    numpy
    pytestCheckHook
  ];
```
