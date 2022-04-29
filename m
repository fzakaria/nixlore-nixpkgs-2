From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Fri, 29 Apr 2022 19:57:40 +0000
Message-ID: <170618.rc862105332@nixpkgs.nixlore.dev>
In-Reply-To: <170618.patch.1eaa0f5a7bb4@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.patch.1eaa0f5a7bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r862105332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skia-pathops/default.nix b/pkgs/development/python-modules/skia-pathops/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "skia-pathops";
> +  version = "0.7.2";
> +
> +  #skia-pathops building from source tries to build "skia" for first and it causes an error "urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>"
> +  #This is why we use wheel.
> +  format = "wheel";

I am sorry but this is not up to standard how we want to package things. Most likely this can be easily worked around. 

If you take a look at https://github.com/fonttools/skia-pathops/blob/master/pyproject.toml you can see that we need setuptools-scm and cython to build. setuptools is already included in setuptools-scm and wheel is part of the python library.

If we look at [setup.py](https://github.com/fonttools/skia-pathops/blob/master/setup.py#L284) we most likely need also pkg-config.

We also want to run tests for which we need pytest, pytest-xdist and pytest-randomly. Keep in mind that we don't want to record coverage to speed things up https://github.com/fonttools/skia-pathops/blob/master/setup.py#L385-L388.
