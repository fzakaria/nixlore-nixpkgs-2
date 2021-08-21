From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.twisted: 20.3.0 -> 21.7.0
Date: Sat, 21 Aug 2021 17:54:09 +0000
Message-ID: <132900.rc693382890@nixpkgs.nixlore.dev>
In-Reply-To: <132900.patch.e41b0b50b0e5@nixpkgs.nixlore.dev>
References: <132900@nixpkgs.nixlore.dev> <132900.patch.e41b0b50b0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132900#discussion_r693382890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
> @@ -15,24 +16,21 @@ buildPythonPackage rec {
> [...]
>  
> -  # zope.interface issue
> -  doCheck = isPy3k;
> -  # Skip a failing test until fixed upstream:
> -  # https://github.com/meejah/txtorcon/issues/250
> +  # Based on what txtorcon tox.ini will automatically test, allow back as far
> +  # as Python 3.5.
> +  disabled = python3Packages.pythonOlder "3.5"

```suggestion
  disabled = pythonOlder "3.5"
```
