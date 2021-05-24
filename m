From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-learn: unbreak darwin
Date: Mon, 24 May 2021 22:44:04 +0000
Message-ID: <124255.rc638336564@nixpkgs.nixlore.dev>
In-Reply-To: <124255.rc638336161@nixpkgs.nixlore.dev>
References: <124255@nixpkgs.nixlore.dev> <124255.rc638336161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124255#discussion_r638336564
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
> @@ -66,10 +66,30 @@ buildPythonPackage rec {
> [...]
> +    "--pyargs" "sklearn"
> +
> +    # NuSVC memmap tests causes segmentation faults in certain environments
> +    # (e.g. Hydra Darwin machines) related to a long-standing joblib issue
> +    # (https://github.com/joblib/joblib/issues/563). See also:
> +    # https://github.com/scikit-learn/scikit-learn/issues/17582
> +    # Since we are overriding '-k' we need to include the 'disabledTests' from above manually.
> +    "-k" "'not (NuSVC and memmap) ${toString (lib.forEach disabledTests (t: "and not ${t}"))}'"

We tried that. It's because disabledTests concatenates the elements with "or", I think. This is sort of matching multiple tests that each contain both of these two sub-strings.
