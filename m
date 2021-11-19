From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.termplotlib: fix build
Date: Fri, 19 Nov 2021 20:56:42 +0000
Message-ID: <146671.rc753527108@nixpkgs.nixlore.dev>
In-Reply-To: <146671.patch.c93089a1b7f4@nixpkgs.nixlore.dev>
References: <146671@nixpkgs.nixlore.dev> <146671.patch.c93089a1b7f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146671#discussion_r753527108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/termplotlib/default.nix b/pkgs/development/python-modules/termplotlib/default.nix
> @@ -19,13 +19,26 @@ buildPythonPackage rec {
> [...]
>  
>    format = "pyproject";
> -  checkInputs = [ pytestCheckHook numpy exdown gnuplot ];
> +  checkInputs = [
> +    pytestCheckHook
> +    exdown
> +    gnuplot
> +    numpy

```suggestion
```
those should not be duplicated with propagatedBuildInputs
