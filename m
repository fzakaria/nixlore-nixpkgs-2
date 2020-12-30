From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Unbreak assorted python3 packages
Date: Wed, 30 Dec 2020 02:48:25 +0000
Message-ID: <107903.rc549917463@nixpkgs.nixlore.dev>
In-Reply-To: <107903.patch.23e230b8ebb0@nixpkgs.nixlore.dev>
References: <107903@nixpkgs.nixlore.dev> <107903.patch.23e230b8ebb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107903#discussion_r549917463
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
> @@ -21,11 +21,12 @@ buildPythonPackage rec {
> [...]
> -                         and not _generator \
> -                         and not show_versions'
> +    # or very large dependencies (keras + tensorflow) or network access
> +    py.test imblearn -k "not (estimator or \
> +                              classification or \
> +                              _generator or \
> +                              show_versions or \
> +                              test_make_imbalanced_iris)"

may as well just convert this to `pytestCheckHook`
