From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Sun, 23 May 2021 03:56:46 +0000
Message-ID: <122687.rc637482360@nixpkgs.nixlore.dev>
In-Reply-To: <122687.rc634263657@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev> <122687.rc634263657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r637482360
X-GitHub-Login: nbren12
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

See https://github.com/NixOS/nixpkgs/pull/122687#discussion_r635413352
