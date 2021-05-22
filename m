From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Sat, 22 May 2021 15:28:39 +0000
Message-ID: <123323.rc637416947@nixpkgs.nixlore.dev>
In-Reply-To: <123323.patch.b564cfbd9b0c@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev> <123323.patch.b564cfbd9b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#discussion_r637416947
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -121,4 +121,38 @@ let
> [...]
>    };
>  
> -in lib.optionalAttrs (stdenv.hostPlatform == stdenv.buildPlatform ) (environmentTests // integrationTests // overrideTests)
> +  condaTests = let
> +    requests = callPackage ({
> +        autoPatchelfHook,
> +        fetchurl,
> +        python38,

The tests are executed for each Python interpreter. Therefore, here you should pass `python` in, and then disable the test for Python versions not supported. See a bit above where Python versions are limited as well.
