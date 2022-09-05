From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.catboost: 0.24.4 -> 1.0.5
Date: Mon, 05 Sep 2022 14:17:31 +0000
Message-ID: <187008.rc962953410@nixpkgs.nixlore.dev>
In-Reply-To: <187008.patch.61834938fdcc@nixpkgs.nixlore.dev>
References: <187008@nixpkgs.nixlore.dev> <187008.patch.61834938fdcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187008#discussion_r962953410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -1,38 +1,38 @@
> [...]
> -      url = "https://github.com/catboost/catboost/pull/1528/commits/a692ba42e5c0f62e5da82b2f6fccfa77deb3419c.patch";
> -      sha256 = "sha256-fNGucHxsSDFRLk3hFH7rm+zzTdDpY9/QjRs8K+AzVvo=";
> -    })
>    ];
>  
> +  postPatch = ''
> +    # substituteInPlace is too slow for these large files, and the target has lots of numbers in it that change often.
> +    sed -e 's|\$(YMAKE_PYTHON3-.*)/python3|${python3}/bin/python3|' -i make/*.makefile

```suggestion
    sed -e 's|\$(YMAKE_PYTHON3-.*)/python3|${python.interpreter}|' -i make/*.makefile
```
lets make sure to use the right python3.
