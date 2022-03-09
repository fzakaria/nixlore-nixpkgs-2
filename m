From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.pylama: 8.3.6 -> 8.3.7
Date: Wed, 09 Mar 2022 14:57:32 +0000
Message-ID: <158837.rc822737945@nixpkgs.nixlore.dev>
In-Reply-To: <158837.rc822588351@nixpkgs.nixlore.dev>
References: <158837@nixpkgs.nixlore.dev> <158837.rc822588351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158837#discussion_r822737945
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
> @@ -45,14 +47,22 @@ buildPythonPackage rec {
> [...]
>  
>    checkInputs = [
> +    # avoid infinite recursion pylint -> isort -> pylama
> +    (pylint.override {
> +      isort = isort.overridePythonAttrs (old: {
> +        doCheck = false;
> +      });
> +    })

But is it that costly to build them twice?
