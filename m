From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Tue, 08 Mar 2022 11:58:20 +0000
Message-ID: <162538.rc821594331@nixpkgs.nixlore.dev>
In-Reply-To: <162538@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r821594331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-spec-validator/default.nix b/pkgs/development/python-modules/openapi-spec-validator/default.nix
> @@ -1,17 +1,23 @@
> [...]
>      sha256 = "sha256-l/JYhQr8l7BI98JlOFXg+I+masEDwr5Qd8eWCsoq1Jo=";
>    };
>  
> -  propagatedBuildInputs = [ jsonschema openapi-schema-validator pyyaml six setuptools ]
> +  nativeBuildInputs = [ poetry-core ];
> +
> +  propagatedBuildInputs = [ jsonschema openapi-schema-validator pyyaml six setuptools requests ]
>      ++ (lib.optionals (isPy27) [ pathlib ]);

```suggestion
  propagatedBuildInputs = [ jsonschema openapi-schema-validator pyyaml six setuptools requests ];
```
