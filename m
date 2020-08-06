From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dask-gateway: init at 0.8.0
Date: Thu, 06 Aug 2020 02:40:07 +0000
Message-ID: <94693.rc466111731@nixpkgs.nixlore.dev>
In-Reply-To: <94693.patch.799ec5e9dd1a@nixpkgs.nixlore.dev>
References: <94693@nixpkgs.nixlore.dev> <94693.patch.799ec5e9dd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94693#discussion_r466111731
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-gateway/default.nix b/pkgs/development/python-modules/dask-gateway/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  propagatedBuildInputs = [
> +    aiohttp
> +    dask
> +    distributed
> +  ];
> +
> +  # tests not included with sdist and requires cluster for testing
> +  doCheck = false;

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
