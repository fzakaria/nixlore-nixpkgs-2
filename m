From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.keyring: disable keychain tests on darwin
Date: Thu, 22 Apr 2021 12:19:15 +0000
Message-ID: <120206.rc618348230@nixpkgs.nixlore.dev>
In-Reply-To: <120206.patch.8967e3c9e020@nixpkgs.nixlore.dev>
References: <120206@nixpkgs.nixlore.dev> <120206.patch.8967e3c9e020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120206#discussion_r618348230
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
> @@ -34,7 +34,23 @@ buildPythonPackage rec {
> [...]
> +  # Keychain communications isn't possible in our build environment
> +  # keyring.errors.KeyringError: Can't get password from keychain: (-25307, 'Unknown Error')
> +  disabledTests = lib.optionals (stdenv.isDarwin) [
> +    "test_multiprocess_get"
> +    "test_multiprocess_get_after_native_get"
> +  ];
> +
> +  disabledTestsPaths = lib.optional (stdenv.isDarwin) "tests/backends/test_macOS.py";

This line doesn't make much sense. I doubt they are executed on Linux, so why not always disable them?
