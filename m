From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Fri, 18 Nov 2022 07:41:29 +0000
Message-ID: <199910.rc1026110335@nixpkgs.nixlore.dev>
In-Reply-To: <199910.patch.ca2679963460@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev> <199910.patch.ca2679963460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#discussion_r1026110335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -70,18 +80,39 @@ in buildPythonPackage rec {
> [...]
> -    ${python.interpreter} -m numba.runtests
> -  '';
> +    runHook preCheck
>  
> -  # ImportError: cannot import name '_typeconv'
> -  doCheck = false;
> +    pushd $(mktemp -d)
> +    HOME=. ${python.interpreter} -m numba.runtests -m $NIX_BUILD_CORES numba.tests.test_usecases

```suggestion
    HOME=$PWD ${python.interpreter} -m numba.runtests -m $NIX_BUILD_CORES numba.tests.test_usecases
```

. would be incorrect if the process changes directory
