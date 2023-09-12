From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pypaBuildHook: fix conflicts via propagated inputs
Date: Tue, 12 Sep 2023 15:15:45 +0000
Message-ID: <254547.rc1323201132@nixpkgs.nixlore.dev>
In-Reply-To: <254547.patch.c57e6b692ab0@nixpkgs.nixlore.dev>
References: <254547@nixpkgs.nixlore.dev> <254547.patch.c57e6b692ab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254547#discussion_r1323201132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bootstrap/build/default.nix b/pkgs/development/python-modules/bootstrap/build/default.nix
> @@ -40,10 +43,24 @@ let
> [...]
> -  ];
> +  # like the installPhase above, but wrapping the pyproject-build command
> +  # to set up PYTHONPATH with the correct dependencies.
> +  # This allows using `pyproject-build` without propagating its dependencies
> +  # into the build environment, which is necessary to prevent
> +  # pythonCatchConflicts from raising false positive alerts.
> +  # This would happen whenever the package to build has a dependency on
> +  # another version of a package that is also a dependency of pyproject-build.

```suggestion
  # like the installPhase above, but wrapping the pyproject-build command to set up PYTHONPATH with the correct dependencies.
  # This allows using `pyproject-build` without propagating its dependencies into the build environment,
  # which is necessary to prevent pythonCatchConflicts from raising false positive alerts.
  # This would happen whenever the package to build has a dependency on another version of a package that is also a dependency of pyproject-build.
```
one sentence per line is way easier to read for some people like me
