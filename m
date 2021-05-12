From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Wed, 12 May 2021 14:22:43 +0000
Message-ID: <122687.rc631088864@nixpkgs.nixlore.dev>
In-Reply-To: <122687@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r631088864
X-GitHub-Login: rmcgibbo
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

Perhaps this comment is no longer true, since this built cleanly on linux in the sandbox under @r-rmcgibbo, and because of the `lib.optionals stdenv.isDarwin`, the test wasn't skipped.
