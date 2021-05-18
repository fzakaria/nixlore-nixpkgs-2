From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Tue, 18 May 2021 10:49:10 +0000
Message-ID: <122687.rc634263657@nixpkgs.nixlore.dev>
In-Reply-To: <122687.patch.cb2891b8c887@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev> <122687.patch.cb2891b8c887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r634263657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
> @@ -69,7 +69,17 @@ buildPythonPackage rec {
> [...]
>  
> -  pytestFlagsArray = [ "-n" "$NIX_BUILD_CORES" "--pyargs" "sklearn" ];
> +  pytestFlagsArray = [
> +    # NuSVC memmap tests causes segmentation faults in certain environments
> +    # (e.g. Hydra Darwin machines) related to a long-standing joblib issue
> +    # (https://github.com/joblib/joblib/issues/563). See also:
> +    # https://github.com/scikit-learn/scikit-learn/issues/17582
> +    "-k 'not (NuSVC and memmap)'"

Please use disabledTests instead.
