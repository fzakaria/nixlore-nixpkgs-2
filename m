From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pgspecial: add configobj to checkInputs
Date: Wed, 28 Apr 2021 00:09:12 +0000
Message-ID: <120949.rc621711517@nixpkgs.nixlore.dev>
In-Reply-To: <120949.patch.1d298e1a8f3c@nixpkgs.nixlore.dev>
References: <120949@nixpkgs.nixlore.dev> <120949.patch.1d298e1a8f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120949#discussion_r621711517
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgspecial/default.nix b/pkgs/development/python-modules/pgspecial/default.nix
> @@ -1,4 +1,11 @@
> -{ lib, buildPythonPackage, fetchPypi, pytest, psycopg2, click, sqlparse }:
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pytest

```suggestion
, pytestCheckHook
```

and then instead of `checkPhase` set the following:

```
  preChecK = ''
    # can you check if these still exist?
    find tests -name \*.pyc -delete
  '';

  checkInputs = [
    configobj
    pytestCheckHook
  ];
```
