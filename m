From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.mypy: 0.812 -> 0.910
Date: Fri, 01 Oct 2021 18:45:10 +0000
Message-ID: <130173.rc720468408@nixpkgs.nixlore.dev>
In-Reply-To: <130173.patch.e4580998eff0@nixpkgs.nixlore.dev>
References: <130173@nixpkgs.nixlore.dev> <130173.patch.e4580998eff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130173#discussion_r720468408
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -1,18 +1,31 @@
> [...]
> +, typed-ast
>  , mypy-extensions
>  , typing-extensions
> +, toml
> +, types-toml
> +, types-typed-ast
>  }:
>  buildPythonPackage rec {

```suggestion
let
  pythonEnv = python.withPackages (_: [ types-toml types-typed-ast ]);
in buildPythonPackage rec {
```
