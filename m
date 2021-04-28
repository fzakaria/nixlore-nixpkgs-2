From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.importlib-resources: use version 3.3.1 for python2
Date: Wed, 28 Apr 2021 16:23:12 +0000
Message-ID: <121047.rc622342225@nixpkgs.nixlore.dev>
In-Reply-To: <121047.patch.c14d9e4ec8b5@nixpkgs.nixlore.dev>
References: <121047@nixpkgs.nixlore.dev> <121047.patch.c14d9e4ec8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121047#discussion_r622342225
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlib-resources/2.nix b/pkgs/development/python-modules/importlib-resources/2.nix
> @@ -0,0 +1,37 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, setuptools_scm
> +, toml
> +, importlib-metadata
> +, typing ? null

? null needs to be removed, unless the  nulls are taken care of. In this case, those packages would only be added if Python < version. Since this expression is for Python 2 only, the ? can simply be removed.
