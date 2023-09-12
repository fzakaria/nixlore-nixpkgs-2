From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pypaBuildHook: fix conflicts via propagated inputs
Date: Tue, 12 Sep 2023 15:18:51 +0000
Message-ID: <254547.rc1323206549@nixpkgs.nixlore.dev>
In-Reply-To: <254547.patch.c57e6b692ab0@nixpkgs.nixlore.dev>
References: <254547@nixpkgs.nixlore.dev> <254547.patch.c57e6b692ab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254547#discussion_r1323206549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -66,7 +66,47 @@ in {
> [...]
> +          propagatedBuildInputs =
> +            [
> +              # At least one dependency of `build` should be included here to
> +              # keep the test meaningful
> +              (mkConflict pythonForBuild.pkgs.tomli)
> +            ]
> +            # setuptools is also needed to build the example project
> +            ++ [ pythonForBuild.pkgs.setuptools ];

```suggestion
          propagatedBuildInputs = [
            # At least one dependency of `build` should be included here to
            # keep the test meaningful
            (mkConflict pythonForBuild.pkgs.tomli)

            # setuptools is also needed to build the example project
            pythonForBuild.pkgs.setuptools
          ];
```
