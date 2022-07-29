From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mlxtend: 0.19.0 -> 0.20.0
Date: Fri, 29 Jul 2022 13:32:01 +0000
Message-ID: <183223.rc933270166@nixpkgs.nixlore.dev>
In-Reply-To: <183223.patch.b30a3b8cd49b@nixpkgs.nixlore.dev>
References: <183223@nixpkgs.nixlore.dev> <183223.patch.b30a3b8cd49b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183223#discussion_r933270166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlxtend/default.nix b/pkgs/development/python-modules/mlxtend/default.nix
> @@ -39,13 +34,33 @@ buildPythonPackage rec {
> [...]
> +    # ValueError: fill value must be 0 when converting to COO matrix
> +    "test_sparsedataframe_notzero_column"
> +  ];
> +
> +  disabledTestPaths = [
> +    # import file mismatch:
> +    # imported module 'mlxtend.evaluate.f_test' has this __file__ attribute:
> +    #   /build/source/build/lib/mlxtend/evaluate/f_test.py

Maybe we need to remove the build directory so that we are only using the installed files?
