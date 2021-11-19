From: "Prillan" <Prillan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.termplotlib: fix build
Date: Fri, 19 Nov 2021 21:58:05 +0000
Message-ID: <146671.rc753556901@nixpkgs.nixlore.dev>
In-Reply-To: <146671.rc753527108@nixpkgs.nixlore.dev>
References: <146671@nixpkgs.nixlore.dev> <146671.rc753527108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146671#discussion_r753556901
X-GitHub-Login: Prillan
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

The library needs `gnuplot` to work properly, but it doesn't seem like the binary is propagated correctly. Do you know how to fix that @SuperSandro2000?

```
$ nix-shell -I nixpkgs=./. -p 'python39Packages.termplotlib' --run 'gnuplot --version'
gnuplot 5.4 patchlevel 2
$ nix-shell -I nixpkgs=./. -p 'python39.withPackages (pkgs: [pkgs.termplotlib])' --run 'gnuplot --version'
/tmp/nix-shell-192163-0/rc: line 3: gnuplot: command not found
```
