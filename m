From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Sun, 23 May 2021 03:54:42 +0000
Message-ID: <122687.rc637482163@nixpkgs.nixlore.dev>
In-Reply-To: <122687.rc635009730@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev> <122687.rc635009730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r637482163
X-GitHub-Login: nbren12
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

I just restored the old way, and it works locally for me:
```
$ nix-build -A python39Packages.scikit-learn . -j 4
/nix/store/g0q4fmry9kg1cc9ia1zqan0qj2ys5zji-python3.9-scikit-learn-0.24.1
```
