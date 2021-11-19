From: "Prillan" <Prillan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.termplotlib: fix build
Date: Fri, 19 Nov 2021 21:01:01 +0000
Message-ID: <146671.rc753529383@nixpkgs.nixlore.dev>
In-Reply-To: <146671.rc753527108@nixpkgs.nixlore.dev>
References: <146671@nixpkgs.nixlore.dev> <146671.rc753527108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146671#discussion_r753529383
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

Surprisingly, the tests fail with `No such file or directory: 'gnuplot'` if I remove those :thinking:
