From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.atomman: 1.4.4 -> 1.4.5
Date: Sun, 04 Sep 2022 08:56:27 +0000
Message-ID: <188085.rc962277086@nixpkgs.nixlore.dev>
In-Reply-To: <188085.patch.6e52d15cc150@nixpkgs.nixlore.dev>
References: <188085@nixpkgs.nixlore.dev> <188085.patch.6e52d15cc150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188085#discussion_r962277086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atomman/default.nix b/pkgs/development/python-modules/atomman/default.nix
> @@ -56,13 +65,18 @@ buildPythonPackage rec {
> [...]
> -      and not test_build_unit and not test_set_and_get_in_units \
> -      and not test_set_literal and not test_scalar_model " \
> -      --ignore tests/plot/test_interpolate.py \
> -      --ignore tests/tools/test_vect_angle.py
> +    runHook preCheck
> +
> +    # pytestCheckHook doesn't work because it imports atomman from the current
> +    # directory instead of from where `pip` installs it, and it cannot import

Did you try rm'ing that directory or prepending PYTHONPATH with the directory from $out? If that works we prefer that route.
