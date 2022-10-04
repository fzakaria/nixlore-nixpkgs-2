From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openapi-core: 0.14.2 -> 0.15.0
Date: Tue, 04 Oct 2022 13:57:15 +0000
Message-ID: <194236.rc986902168@nixpkgs.nixlore.dev>
In-Reply-To: <194236.patch.67da50157b69@nixpkgs.nixlore.dev>
References: <194236@nixpkgs.nixlore.dev> <194236.patch.67da50157b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194236#discussion_r986902168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-core/default.nix b/pkgs/development/python-modules/openapi-core/default.nix
> @@ -1,85 +1,80 @@
> [...]
> -    "test_django_rest_framework_apiview"
> -  ];
> +  postPatch = ''
> +    # Fix "error: unrecognized arguments"
> +    substituteInPlace pyproject.toml --replace "--cov=openapi_core" ""
> +    substituteInPlace pyproject.toml --replace "--cov-report=term-missing" ""
> +    substituteInPlace pyproject.toml --replace "--cov-report=xml" ""
> +  '';

```suggestion
```
