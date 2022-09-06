From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.bayesian-optimization: Fix broken tests
Date: Tue, 06 Sep 2022 16:48:36 +0000
Message-ID: <181205.rc963950884@nixpkgs.nixlore.dev>
In-Reply-To: <181205.patch.4cfd241b1cb7@nixpkgs.nixlore.dev>
References: <181205@nixpkgs.nixlore.dev> <181205.patch.4cfd241b1cb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181205#discussion_r963950884
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
> @@ -25,15 +26,29 @@ buildPythonPackage rec {
> [...]
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  disabledTests = [
> +    # New sklearn broke one test
> +    # https://github.com/fmfn/BayesianOptimization/issues/243
> +    "test_suggest_with_one_observation"
> +  ];

```suggestion
  ];
  
  pythonImportsCheck = [ "bayes_opt" ];
```
