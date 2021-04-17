From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] python3Packages.deepdiff: fix build
Date: Sat, 17 Apr 2021 15:58:52 +0000
Message-ID: <119703.rc615271236@nixpkgs.nixlore.dev>
In-Reply-To: <119703.patch.a63e80407da4@nixpkgs.nixlore.dev>
References: <119703@nixpkgs.nixlore.dev> <119703.patch.a63e80407da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119703#discussion_r615271236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clevercsv/default.nix b/pkgs/development/python-modules/clevercsv/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pythonImportsCheck = [
> +    "clevercsv"
> +    "clevercsv.cparser"
> +  ];
> +
> +  checkPhase = ''
> +    # by linking the installed version the tests also have access to compiled native libraries
> +    rm -rf clevercsv

```suggestion
    rm -r clevercsv
```

Normally -f is not required and hides if the directory changes.
