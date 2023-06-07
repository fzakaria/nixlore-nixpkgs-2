From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 0.7.1 -> 0.8.0
Date: Wed, 07 Jun 2023 19:43:11 +0000
Message-ID: <232602.rc1222079292@nixpkgs.nixlore.dev>
In-Reply-To: <232602.patch.acab7316b34d@nixpkgs.nixlore.dev>
References: <232602@nixpkgs.nixlore.dev> <232602.patch.acab7316b34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232602#discussion_r1222079292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -139,13 +139,28 @@ buildPythonPackage rec {
> [...]
> +    "--deselect=ibis/tests/sql/test_sqlalchemy.py::test_no_cart_join"
> +    "--deselect=ibis/backends/tests/test_temporal.py::test_temporal_binop"
> +    "--deselect=ibis/backends/tests/test_temporal.py::test_interval_literal"
>    ];
>  
>    # patch out tests that check formatting with black
>    postPatch = ''
>      find ibis/tests -type f -name '*.py' -exec sed -i \

```suggestion
  postPatch = ''
    # patch out tests that check formatting with black
    find ibis/tests -type f -name '*.py' -exec sed -i \
```
