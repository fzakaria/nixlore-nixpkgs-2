From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shap: fix broken package
Date: Thu, 10 Feb 2022 17:13:20 +0000
Message-ID: <158984.rc803910743@nixpkgs.nixlore.dev>
In-Reply-To: <158984.patch.643d5fedbf50@nixpkgs.nixlore.dev>
References: <158984@nixpkgs.nixlore.dev> <158984.patch.643d5fedbf50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158984#discussion_r803910743
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
> @@ -35,29 +38,49 @@ buildPythonPackage rec {
> [...]
> -    "test_sum_match_gradient_boosting_classifier"
> -    "test_single_row_gradient_boosting_classifier"
> -    "test_HistGradientBoostingClassifier_proba"
> -    "test_HistGradientBoostingClassifier_multidim"
> -    "test_sum_match_gradient_boosting_regressor"
> -    "test_single_row_gradient_boosting_regressor"
> +  pytestFlagsArray = [
> +    "--deselect" "tests/explainers/test_kernel.py::test_kernel_shap_with_a1a_sparse_zero_background"

why not use the old `disabledTests` paradigm?
```suggestion
  disabledTests = [
    "test_kernel_shap_with_a1a_sparse_zero_background"
```
