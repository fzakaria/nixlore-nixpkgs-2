From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Wed, 19 May 2021 08:10:14 +0000
Message-ID: <122687.rc635009730@nixpkgs.nixlore.dev>
In-Reply-To: <122687.patch.cb2891b8c887@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev> <122687.patch.cb2891b8c887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r635009730
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
> @@ -61,15 +61,27 @@ buildPythonPackage rec {
> [...]
> +    # Skip test_feature_importance_regression - does web fetch
> +    "test_feature_importance_regression"
> +    # NuSVC memmap tests causes segmentation faults in certain environments
> +    # (e.g. Hydra Darwin machines) related to a long-standing joblib issue
> +    # (https://github.com/joblib/joblib/issues/563). See also:
> +    # https://github.com/scikit-learn/scikit-learn/issues/17582
> +    "(NuSVC and memmap)"
> +  ];

```suggestion
  disabledTests = [
    # Skip test_feature_importance_regression - does web fetch
    "test_feature_importance_regression"

    # failing on macos
    "check_regressors_train"
    "check_classifiers_train"
    "xfail_ignored_in_check_estimator"

    # NuSVC memmap tests causes segmentation faults in certain environments
    # (e.g. Hydra Darwin machines) related to a long-standing joblib issue
    # (https://github.com/joblib/joblib/issues/563). See also:
    # https://github.com/scikit-learn/scikit-learn/issues/17582
    "NuSVC"
    "memmap"
  ];
```
