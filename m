From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.twisted: 20.3.0 -> 21.7.0
Date: Sat, 21 Aug 2021 15:45:35 +0000
Message-ID: <132900.rc693369584@nixpkgs.nixlore.dev>
In-Reply-To: <132900.patch.e41b0b50b0e5@nixpkgs.nixlore.dev>
References: <132900@nixpkgs.nixlore.dev> <132900.patch.e41b0b50b0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132900#discussion_r693369584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
> @@ -15,21 +16,19 @@ buildPythonPackage rec {
> [...]
>  
>    # zope.interface issue
>    doCheck = isPy3k;
> -  # Skip a failing test until fixed upstream:
> -  # https://github.com/meejah/txtorcon/issues/250
>    checkPhase = ''
> -    pytest --ignore=test/test_util.py .
> +    python -m twisted.trial -j $NIX_BUILD_CORES ./test

```suggestion
    ${python.interpreter} -m twisted.trial -j $NIX_BUILD_CORES ./test
```
