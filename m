From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 0.7.1 -> 0.8.0
Date: Wed, 07 Jun 2023 19:42:39 +0000
Message-ID: <232602.rc1222078891@nixpkgs.nixlore.dev>
In-Reply-To: <232602.patch.c46ddfe23fbf@nixpkgs.nixlore.dev>
References: <232602@nixpkgs.nixlore.dev> <232602.patch.c46ddfe23fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232602#discussion_r1222078891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -47,6 +46,14 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  disabledTests = [
> +    "test_install_non_existent_extension"
> +  ];
> +
> +  preCheck = ''
> +    HOME="$(mktemp -d)"

```suggestion
    export HOME="$(mktemp -d)"
```
