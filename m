From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitimage: 0.18.1 -> 0.18.3
Date: Thu, 09 Sep 2021 10:37:39 +0000
Message-ID: <137038.rc705205719@nixpkgs.nixlore.dev>
In-Reply-To: <137038.rc705070815@nixpkgs.nixlore.dev>
References: <137038@nixpkgs.nixlore.dev> <137038.rc705070815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137038#discussion_r705205719
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
> @@ -43,12 +52,41 @@ buildPythonPackage rec {
> [...]
>  
> -  # No tests in archive
> -  doCheck = false;
> +  # See the explanation above
> +  checkPhase = ''
> +    rm -r skimage
> +    export INSTALL_PATH=$out/${python.sitePackages}
> +    pytest $INSTALL_PATH \

The reason is to add correct paths to tests, both the root test path and ignore paths. Af far as i understand, `pytestCheckHook` is tailored to execution of tests in the build directory, not in the nix store. Here the problem is twofold: cythonized modules require "tricking" Python to not import build dir's `skimage`, and the tests are inside of the package, not in the separate `tests` dir. `skimage/` can be removed/renamed, but it would still leave relative imports in test scripts broken.

I will add it to the comments.
