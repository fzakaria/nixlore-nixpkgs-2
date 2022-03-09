From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.pylama: 8.3.6 -> 8.3.7
Date: Wed, 09 Mar 2022 12:17:38 +0000
Message-ID: <158837.rc822588351@nixpkgs.nixlore.dev>
In-Reply-To: <158837@nixpkgs.nixlore.dev>
References: <158837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158837#discussion_r822588351
X-GitHub-Login: mweinelt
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

The alternative to this approach is to copy the tests into a separate output and move the checks into `passthru.tests`. That way we wouldn't need to build another isort & pylint. Check the uvicorn package for example.
