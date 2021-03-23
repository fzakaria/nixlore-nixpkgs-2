From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.loguru: unbreak
Date: Tue, 23 Mar 2021 18:35:20 +0000
Message-ID: <117381.rc599835556@nixpkgs.nixlore.dev>
In-Reply-To: <117381.patch.24947ba96c28@nixpkgs.nixlore.dev>
References: <117381@nixpkgs.nixlore.dev> <117381.patch.24947ba96c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117381#discussion_r599835556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loguru/default.nix b/pkgs/development/python-modules/loguru/default.nix
> @@ -10,6 +18,14 @@ buildPythonPackage rec {
> [...]
> +      url = "https://github.com/Delgan/loguru/commit/31cf758ee9d22dbfa125f38153782fe20ac9dce5.patch";
> +      sha256 = "1lzbs8akg1s7s6xjl3samf4c4bpssqvwg5fn3mwlm4ysr7jd5y67";
> +    })
> +  ];
> +
>    checkInputs = [ pytestCheckHook colorama ];
>  
>    pytestFlagsArray = lib.optionals stdenv.isDarwin [ "--ignore=tests/test_multiprocessing.py" ];

```suggestion
  disabledTestPaths = lib.optionals stdenv.isDarwin [ "tests/test_multiprocessing.py" ];
```
