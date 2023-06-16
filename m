From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pytest-testinfra: init at 8.1.0
Date: Fri, 16 Jun 2023 11:37:39 +0000
Message-ID: <223291.rc1232133657@nixpkgs.nixlore.dev>
In-Reply-To: <223291.patch.7bff033522e9@nixpkgs.nixlore.dev>
References: <223291@nixpkgs.nixlore.dev> <223291.patch.7bff033522e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223291#discussion_r1232133657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-testinfra/default.nix b/pkgs/development/python-modules/pytest-testinfra/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    pytestCheckHook
> +    pytest-xdist
> +    pywinrm
> +    salt
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$(pwd)

```suggestion
    export HOME=$(mktemp -d)
```
it is usually nicer to not litter PWD with random things.
