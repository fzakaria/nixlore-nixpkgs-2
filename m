From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlxtend: fix tests
Date: Mon, 20 Feb 2023 16:12:59 +0000
Message-ID: <217278.rc1112137805@nixpkgs.nixlore.dev>
In-Reply-To: <217278.patch.358b60c804af@nixpkgs.nixlore.dev>
References: <217278@nixpkgs.nixlore.dev> <217278.patch.358b60c804af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217278#discussion_r1112137805
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlxtend/default.nix b/pkgs/development/python-modules/mlxtend/default.nix
> @@ -24,28 +24,48 @@ buildPythonPackage rec {
> [...]
> +    "--ignore=mlxtend/image"
> +
> +    # tests that import deprecated sklearn datasets
> +    "--ignore=mlxtend/evaluate/f_test.py"
> +    "--ignore=mlxtend/feature_selection/tests/test_column_selector.py"
> +    "--ignore=mlxtend/feature_selection/tests/test_exhaustive_feature_selector.py"
> +    "--ignore=mlxtend/feature_selection/tests/test_sequential_feature_selector.py"
> +    "--ignore=mlxtend/feature_selection/tests/test_sequential_feature_selector_feature_groups.py"

Using `disabledTestPaths` is the modern way ([17.27.1.2.5. Using pytestCheckHook](https://nixos.org/manual/nixpkgs/stable/#user-guide)).

```suggestion
  pytestFlagsArray = [
    "-sv"
  ];
  
  disabledTestPaths = [
    # image tests download files over the network
    "mlxtend/image"
    # tests that import deprecated sklearn datasets
    "mlxtend/evaluate/f_test.py"
    "mlxtend/feature_selection/tests/test_column_selector.py"
    "mlxtend/feature_selection/tests/test_exhaustive_feature_selector.py"
    "mlxtend/feature_selection/tests/test_sequential_feature_selector.py"
    "mlxtend/feature_selection/tests/test_sequential_feature_selector_feature_groups.py"
  ];
```
