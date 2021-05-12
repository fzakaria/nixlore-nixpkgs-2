From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Wed, 12 May 2021 16:02:52 +0000
Message-ID: <122687.rc631183338@nixpkgs.nixlore.dev>
In-Reply-To: <122687.rc631088864@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev> <122687.rc631088864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r631183338
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikitlearn/default.nix b/pkgs/development/python-modules/scikitlearn/default.nix
> @@ -54,16 +54,33 @@ buildPythonPackage rec {
> [...]
> +
> +  disabledTests = lib.optionals stdenv.isDarwin [
> +    # test causes segmentation fault for darwin builds on hydra
> +    # Probably related to a long-standing joblib issue
> +    # (https://github.com/joblib/joblib/issues/563). See also:
> +    # https://github.com/scikit-learn/scikit-learn/issues/17582
> +    "test_estimators[NuSVC()-check_estimators_fit_returns_self(readonly_memmap=True)]"
> +    # Skip test_feature_importance_regression - does web fetch

Good point. I think sklearn now skips network tests by default: https://github.com/scikit-learn/scikit-learn/blob/2bd3a4db529d707a9862d69cc1ddbcbe7a6054b8/sklearn/conftest.py#L31. I removed this.
