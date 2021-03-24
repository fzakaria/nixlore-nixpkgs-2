From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdbscan: unbreak
Date: Wed, 24 Mar 2021 12:04:46 +0000
Message-ID: <117410.rc600415580@nixpkgs.nixlore.dev>
In-Reply-To: <117410.patch.877c07041509@nixpkgs.nixlore.dev>
References: <117410@nixpkgs.nixlore.dev> <117410.patch.877c07041509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117410#discussion_r600415580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
> @@ -18,11 +19,18 @@ buildPythonPackage rec {
> [...]
> +      url = "https://github.com/scikit-learn-contrib/hdbscan/pull/468/commits/b794b7da561fcb3fb0b9b113107b443dbc64d371.patch";
> +      sha256 = "07d7jdwk0b8kgaqkifd529sarji01j1jiih7cfccc5kxmlb5py9h";
> +    })
> +  ];
>  
>    nativeBuildInputs = [ cython ];
>    propagatedBuildInputs = [ numpy scipy scikitlearn joblib six ];
> +  preCheck = "cd hdbscan/tests/ && rm __init__.py";

```suggestion
  preCheck = ''
    cd hdbscan/tests/
    rm __init__.py
  '';
```
