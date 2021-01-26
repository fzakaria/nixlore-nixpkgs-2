From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.gym: Remove stale substituteInPlace, pythonPackages.*: Disable tests, treewide: update permanent url redirects
Date: Tue, 26 Jan 2021 09:40:26 +0000
Message-ID: <110824.rc564373389@nixpkgs.nixlore.dev>
In-Reply-To: <110824.rc564338369@nixpkgs.nixlore.dev>
References: <110824@nixpkgs.nixlore.dev> <110824.rc564338369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110824#discussion_r564373389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qreactor/default.nix b/pkgs/development/python-modules/qreactor/default.nix
> @@ -24,14 +23,13 @@ buildPythonPackage rec {
> [...]
> -  ];
> -
>    pythonImportsCheck = [
>      "qreactor"
>    ];
>  
> +  # no tests executed
> +  doCheck = false;

> If it's equivalent, why does pythonImportsCheck not need the pyqt5 input?

It takes propagatedBuildInputs and does something like ``python -c 'import X'``

> Also I'm still not sure what the advantage of explicitly disabling checks is

We do not surprisingly execute tests when updating.

> it just means when upstream ever starts adding tests we're likely to miss them.

That is the duty of the maintainer to check. For Python the importsCheck is usually enough and catches the same bugs as running the tests itself for small packages. Most other test failures are logic mistakes.

> Perhaps at least say something about it in the commit message?

This is the 5th PR of this kind and to be honest I am to lazy to do a proper description.
