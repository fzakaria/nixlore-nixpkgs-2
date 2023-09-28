From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pytest-postgresql: init at 5.0.0
Date: Thu, 28 Sep 2023 00:04:49 +0000
Message-ID: <257714.rc1339357240@nixpkgs.nixlore.dev>
In-Reply-To: <257714.patch.46dfdf0c8370@nixpkgs.nixlore.dev>
References: <257714@nixpkgs.nixlore.dev> <257714.patch.46dfdf0c8370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257714#discussion_r1339357240
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-postgresql/default.nix b/pkgs/development/python-modules/pytest-postgresql/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  disabledTests = [
> +    # permissions issue running pg as Nixbld user
> +    "test_executor_init_with_password"
> +    # "ValueError: Pytest terminal summary report not found"
> +    "test_postgres_options_config_in_cli"
> +    "test_postgres_options_config_in_ini"
> +  ];
> +  pythonImportsCheck = [ "pytest_postgresql" ];

```suggestion
  pythonImportsCheck = [ "pytest_postgresql" "pytest_postgresql.executor" ];
```
