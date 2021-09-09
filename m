From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools-scm: 6.0.1 -> 6.3.1, enable tests
Date: Thu, 09 Sep 2021 13:39:16 +0000
Message-ID: <136644.rc705342414@nixpkgs.nixlore.dev>
In-Reply-To: <136644.rc705082030@nixpkgs.nixlore.dev>
References: <136644@nixpkgs.nixlore.dev> <136644.rc705082030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136644#discussion_r705342414
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm/default.nix b/pkgs/development/python-modules/setuptools-scm/default.nix
> @@ -1,29 +1,36 @@
> [...]
> +  pythonImportsCheck = [
> +    "setuptools_scm"
> +  ];
>  
> -  # Requires pytest, circular dependency
> +  # check in passhtru.tests.pytest to escape infinite recursion on pytest
>    doCheck = false;
> -  pythonImportsCheck = [ "setuptools_scm" ];

It is not removed, it is just moved above checkPhase, because it is executed before it.
