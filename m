From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette: fix build
Date: Sat, 06 Feb 2021 18:12:05 +0000
Message-ID: <111079.rc571466930@nixpkgs.nixlore.dev>
In-Reply-To: <111079.patch.2a8bf55892a0@nixpkgs.nixlore.dev>
References: <111079@nixpkgs.nixlore.dev> <111079.patch.2a8bf55892a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111079#discussion_r571466930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
> @@ -46,12 +46,15 @@ buildPythonPackage rec {
> [...]
>      databases
> +    pytest-asyncio
> +    pytest-cov
>      pytestCheckHook
>      typing-extensions
>    ];
>  
>    pytestFlagsArray = [ "--ignore=tests/test_graphql.py" ];

```suggestion
  disabledTestFiles = [ "tests/test_graphql.py" ];
```
