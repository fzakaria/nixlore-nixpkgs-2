From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitimage: 0.18.1 -> 0.18.3
Date: Wed, 08 Sep 2021 21:48:14 +0000
Message-ID: <137038.rc704798905@nixpkgs.nixlore.dev>
In-Reply-To: <137038.patch.7f7525794ae9@nixpkgs.nixlore.dev>
References: <137038@nixpkgs.nixlore.dev> <137038.patch.7f7525794ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137038#discussion_r704798905
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
> @@ -43,12 +52,41 @@ buildPythonPackage rec {
> [...]
> -  # No tests in archive
> -  doCheck = false;
> +  # See the explanation above
> +  checkPhase = ''
> +    rm -r skimage
> +    export INSTALL_PATH=$out/${python.sitePackages}
> +    pytest $INSTALL_PATH \
> +      --ignore=$INSTALL_PATH/skimage/filters/rank/tests/test_rank.py \

It would be good to include reasons for the disabled tests, otherwise it just looks like we're disabling the ones that don't pass, which rather defeats the point ;)
