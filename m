From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools-scm: 6.0.1 -> 6.3.1, enable tests
Date: Thu, 09 Sep 2021 08:05:37 +0000
Message-ID: <136644.rc705088976@nixpkgs.nixlore.dev>
In-Reply-To: <136644.rc705081567@nixpkgs.nixlore.dev>
References: <136644@nixpkgs.nixlore.dev> <136644.rc705081567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136644#discussion_r705088976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm/default.nix b/pkgs/development/python-modules/setuptools-scm/default.nix
> @@ -1,29 +1,36 @@
> [...]
> -  # Requires pytest, circular dependency
> +  # check in passhtru.tests.pytest to escape infinite recursion on pytest
>    doCheck = false;
> -  pythonImportsCheck = [ "setuptools_scm" ];
> +
> +  passthru.tests = {
> +    pytest = callPackage ./tests.nix { };
> +  };

it creates infinite recursions with another python package. This is an upcoming style we are using since a short time for such cases instead of disabling the tests entirely. There are alternatives but they are error prone and if done wrong the package is empty in the end.
