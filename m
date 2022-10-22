From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.passlib: disable native support test on darwin
Date: Sat, 22 Oct 2022 12:37:50 +0000
Message-ID: <197077.rc1002458506@nixpkgs.nixlore.dev>
In-Reply-To: <197077.patch.1d4b6dca92ba@nixpkgs.nixlore.dev>
References: <197077@nixpkgs.nixlore.dev> <197077.patch.1d4b6dca92ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197077#discussion_r1002458506
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/passlib/default.nix b/pkgs/development/python-modules/passlib/default.nix
> @@ -25,12 +26,16 @@ buildPythonPackage rec {
> [...]
> +  ++ passthru.optional-dependencies.bcrypt
> +  ++ passthru.optional-dependencies.totp;
>  
>    disabledTests = [
>      # timming sensitive
>      "test_dummy_verify"
> +  ]
> +  # These tests fail because they don't expect native support for these algorithms

```suggestion
  # These tests fail because they don't expect support for algorithms provided through libxcrypt
```
