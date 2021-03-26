From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apptools: 4.5.0 -> 5.1.0
Date: Fri, 26 Mar 2021 16:08:28 +0000
Message-ID: <117696.rc602415984@nixpkgs.nixlore.dev>
In-Reply-To: <117696.patch.71b624a1ccd5@nixpkgs.nixlore.dev>
References: <117696@nixpkgs.nixlore.dev> <117696.patch.71b624a1ccd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117696#discussion_r602415984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
> @@ -1,34 +1,34 @@
> [...]
> -      sha256 = "001012q1ib5cbib3nq1alh9ckzj588bfrywr8brkd1f6y1pgvngk";
> -    })
> +  propagatedBuildInputs = [
> +    configobj
> +    six
> +    traitsui
> +    importlib-resources
>    ];

```suggestion
  ] ++ lib.optionals (pythonOlder "3.9") [
    importlib-resources
  ];
```
