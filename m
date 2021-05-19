From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Wed, 19 May 2021 16:41:50 +0000
Message-ID: <122687.rc635413352@nixpkgs.nixlore.dev>
In-Reply-To: <122687.rc635009730@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev> <122687.rc635009730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r635413352
X-GitHub-Login: rmcgibbo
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

If the old way works (`pytestFlagsArray`) and disables the right stuff, let's go back to that. The request was well-intentioned, but this is a special case / complex issue, so the general advice need not necessarily apply here. Sorry for all of us yanking you back and forth, @nbren12. You've been a good sport :P
