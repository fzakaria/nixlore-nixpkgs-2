From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools-scm: 6.0.1 -> 6.3.1, enable tests
Date: Thu, 09 Sep 2021 07:55:35 +0000
Message-ID: <136644.rc705081567@nixpkgs.nixlore.dev>
In-Reply-To: <136644.patch.8fa32dafcc31@nixpkgs.nixlore.dev>
References: <136644@nixpkgs.nixlore.dev> <136644.patch.8fa32dafcc31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136644#discussion_r705081567
X-GitHub-Login: samuela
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

Why is the standard checkPhase not feasible here? `tests.nix` does look particularly exotic.
