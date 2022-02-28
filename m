From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyprecice: init at 2.3.0.1
Date: Mon, 28 Feb 2022 18:35:02 +0000
Message-ID: <162217.rc816150417@nixpkgs.nixlore.dev>
In-Reply-To: <162217.patch.7a3aeb6ca30f@nixpkgs.nixlore.dev>
References: <162217@nixpkgs.nixlore.dev> <162217.patch.7a3aeb6ca30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162217#discussion_r816150417
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyprecice/default.nix b/pkgs/development/python-modules/pyprecice/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "precice";
> +    repo = "python-bindings";
> +    rev = "v${version}";
> +    sha256 = "sha256:1yz96pif63ms797bzxbfrjba4mgz7cz5dqrqghn5sg0g1b9qxnn5";
> +  };
> +
> +  propagatedBuildInputs = [ numpy mpi4py cython precice ];
> +  doCheck = false;

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
