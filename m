From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.sphinx: fix reproducibility
Date: Thu, 12 May 2022 11:03:15 +0000
Message-ID: <172642.rc871246689@nixpkgs.nixlore.dev>
In-Reply-To: <172642.patch.c9e09328b67d@nixpkgs.nixlore.dev>
References: <172642@nixpkgs.nixlore.dev> <172642.patch.c9e09328b67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172642#discussion_r871246689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -51,6 +51,13 @@ buildPythonPackage rec {
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace "docutils>=0.14,<0.18" "docutils>=0.14"
> +
> +    # https://github.com/sphinx-doc/sphinx/blob/master/setup.cfg#L4-L6
> +    # we use a version tag
> +    # impurity

```suggestion
    # remove impurity caused by date inclusion 
    # https://github.com/sphinx-doc/sphinx/blob/master/setup.cfg#L4-L6
```
