From: "Prillan" <Prillan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.termplotlib: fix build
Date: Sat, 20 Nov 2021 16:14:07 +0000
Message-ID: <146671.rc753689380@nixpkgs.nixlore.dev>
In-Reply-To: <146671.rc753564815@nixpkgs.nixlore.dev>
References: <146671@nixpkgs.nixlore.dev> <146671.rc753564815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146671#discussion_r753689380
X-GitHub-Login: Prillan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/termplotlib/default.nix b/pkgs/development/python-modules/termplotlib/default.nix
> @@ -19,13 +19,26 @@ buildPythonPackage rec {
> [...]
>    pythonImportsCheck = [ "termplotlib" ];
>  
> -  # there seems to be a newline in the very front of the output
> -  # which causes the test to fail, since it apparently doesn't
> -  # strip whitespace. might be a gnuplot choice? sigh...
> -  disabledTests = [ "test_plot_lim" ];
> +  propagatedBuildInputs = [
> +    gnuplot

I went with the patch approach.
