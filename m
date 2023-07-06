From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages: update many web3 packages
Date: Thu, 06 Jul 2023 08:44:32 +0000
Message-ID: <240007.rc1254129968@nixpkgs.nixlore.dev>
In-Reply-To: <240007.rc1243727075@nixpkgs.nixlore.dev>
References: <240007@nixpkgs.nixlore.dev> <240007.rc1243727075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240007#discussion_r1254129968
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
> @@ -35,6 +35,9 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ] ++ eth-hash.optional-dependencies.pycryptodome;
>  
> +  # Skip Python tests due to mypy related test failure

```

  # Removing a poorly written test case from test suite.
  # TODO work with the upstream
  disabledTestPaths = [
    "tests/functional-utils/test_type_inference.py"
  ];
  ```


Done, this should be elegant enough. To be squashed.
