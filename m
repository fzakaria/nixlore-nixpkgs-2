From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trino-python-client: init at 0.322.0
Date: Sun, 16 Apr 2023 13:32:32 +0000
Message-ID: <226258.rc1167925656@nixpkgs.nixlore.dev>
In-Reply-To: <226258.patch.0e72f5fab962@nixpkgs.nixlore.dev>
References: <226258@nixpkgs.nixlore.dev> <226258.patch.0e72f5fab962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226258#discussion_r1167925656
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trino-python-client/default.nix b/pkgs/development/python-modules/trino-python-client/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    httpretty
> +    pytest-runner
> +    requests-kerberos
> +    sqlalchemy
> +  ];

It would be semantically more correct to reference the optional-dependency groups here. Also, I doubt the project really needs `pytest-runner`, which has been deprecated for years.

```suggestion
  nativeCheckInputs = [
    httpretty
    pytestCheckHook
  ] ++ passthru.optional-dependencies.all;
```
