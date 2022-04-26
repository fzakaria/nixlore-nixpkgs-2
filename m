From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.ffcv: fix build
Date: Tue, 26 Apr 2022 01:04:25 +0000
Message-ID: <170158.rc858139497@nixpkgs.nixlore.dev>
In-Reply-To: <170158.patch.9b2d864e1454@nixpkgs.nixlore.dev>
References: <170158@nixpkgs.nixlore.dev> <170158.patch.9b2d864e1454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170158#discussion_r858139497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
> @@ -19,16 +21,29 @@ buildPythonPackage rec {
> [...]
>  
>    pythonImportsCheck = [ "pytorch_pfn_extras" ];
>  
>    disabledTestPaths = [
>      # Requires optuna which is currently (2022-02-16) marked as broken.
>      "tests/pytorch_pfn_extras_tests/test_config_types.py"
>  
> +    # requires onnxruntime which was removed because of poor maintainability

```suggestion
    # requires onnxruntime which was removed because of poor maintainability
    # See https://github.com/NixOS/nixpkgs/pull/105951 https://github.com/NixOS/nixpkgs/pull/155058
```
