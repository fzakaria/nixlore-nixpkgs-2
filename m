From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-core: init at 2.3.0
Date: Sun, 16 Jul 2023 22:22:03 +0000
Message-ID: <243864.rc1264755829@nixpkgs.nixlore.dev>
In-Reply-To: <243864.rc1264755293@nixpkgs.nixlore.dev>
References: <243864@nixpkgs.nixlore.dev> <243864.rc1264755293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243864#discussion_r1264755829
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "pydantic_core" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    hypothesis
> +    pytest-benchmark

Benchmarks are disabled in `disabledTestPaths`, but still needs to be passed due to [`pyproject.toml` flags](https://github.com/pydantic/pydantic-core/blob/9be711e35760c248094367e0aa117ea7b3013909/pyproject.toml#L76-L81) that are only available via this plugin.
