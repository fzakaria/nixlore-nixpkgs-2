From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitlearn: rename to scikit-learn
Date: Mon, 17 May 2021 11:00:47 +0000
Message-ID: <123017.rc633434252@nixpkgs.nixlore.dev>
In-Reply-To: <123017.rc632923612@nixpkgs.nixlore.dev>
References: <123017@nixpkgs.nixlore.dev> <123017.rc632923612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123017#discussion_r633434252
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
> @@ -54,17 +55,24 @@ buildPythonPackage rec {
> [...]
> +  '';
> +
>    doCheck = !stdenv.isAarch64;
>    # Skip test_feature_importance_regression - does web fetch
>    checkPhase = ''
>      cd $TMPDIR
> -    HOME=$TMPDIR OMP_NUM_THREADS=1 pytest -k "not test_feature_importance_regression" --pyargs sklearn
> +    HOME=$TMPDIR OMP_NUM_THREADS=1 pytest -n $(( $(nproc) + 1 )) -k "not test_feature_importance_regression" --pyargs sklearn

done
