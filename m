From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Tue, 18 May 2021 21:15:15 +0000
Message-ID: <122687.rc634752990@nixpkgs.nixlore.dev>
In-Reply-To: <122687.patch.cb2891b8c887@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev> <122687.patch.cb2891b8c887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r634752990
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
> @@ -66,10 +66,22 @@ buildPythonPackage rec {
> [...]
> +  disabledTests = [
> +    # Skip test_feature_importance_regression - does web fetch
> +    "test_feature_importance_regression"
> +    # NuSVC memmap tests causes segmentation faults in certain environments
> +    # (e.g. Hydra Darwin machines) related to a long-standing joblib issue
> +    # (https://github.com/joblib/joblib/issues/563). See also:
> +    # https://github.com/scikit-learn/scikit-learn/issues/17582
> +    "not (NuSVC and memmap)"

Just a wild guess, but don't we have to remove the `not` when using `disabledTests`?
```suggestion
    "(NuSVC and memmap)"
```
