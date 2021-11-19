From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.termplotlib: fix build
Date: Fri, 19 Nov 2021 22:16:18 +0000
Message-ID: <146671.rc753564815@nixpkgs.nixlore.dev>
In-Reply-To: <146671.patch.c93089a1b7f4@nixpkgs.nixlore.dev>
References: <146671@nixpkgs.nixlore.dev> <146671.patch.c93089a1b7f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146671#discussion_r753564815
X-GitHub-Login: risicle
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

Including this in `propagatedBuildInputs` is probably not as robust as it could be. Arguably it's better than it was. There's no guarantee what the `$PATH` in the finally executed python process is going to be and there's always a possibility injecting `gnuplot` into the broader environment causes conflicts.

A more robust way is to substitute the full path of our `gnuplot` binary in to the source wherever it uses `subprocess` to make a call to it, e.g. https://github.com/nschloe/termplotlib/blob/7a440c76eeb8361cb5793e0a6b070c3d528fcd66/src/termplotlib/plot.py#L20
