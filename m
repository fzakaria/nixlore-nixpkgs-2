From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyjwt: disable failing test for 1.7.1
Date: Mon, 10 May 2021 13:57:25 +0000
Message-ID: <122380.rc629382430@nixpkgs.nixlore.dev>
In-Reply-To: <122380.patch.b56bd9afccf6@nixpkgs.nixlore.dev>
References: <122380@nixpkgs.nixlore.dev> <122380.patch.b56bd9afccf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122380#discussion_r629382430
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
> @@ -29,6 +29,11 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = lib.optionals (lib.versionOlder version "2.0") [
> +    # ecdsa changed internal behavior, required if one does 1.7.1 overriding
> +    "ec_verify_should_return_false_if_signature_invalid"

And after merging I noticed the test name is wrong.

```
FAILED tests/contrib/test_algorithms.py::TestEcdsaAlgorithms::test_ec_verify_should_return_false_if_signature_invalid
```
