From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.tiler: unpin setuptools-scm dependency
Date: Wed, 16 Aug 2023 02:48:39 +0000
Message-ID: <248949.rc1295325737@nixpkgs.nixlore.dev>
In-Reply-To: <248949.rc1294317790@nixpkgs.nixlore.dev>
References: <248949@nixpkgs.nixlore.dev> <248949.rc1294317790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248949#discussion_r1295325737
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiler/default.nix b/pkgs/development/python-modules/tiler/default.nix
> @@ -17,8 +20,19 @@ buildPythonPackage rec {
> [...]
> +      hash = "sha256-TMr3LJtiKUxJv2pAzAd8CWs3AtWsF0YS79NzKBN5TKM=";
> +    })
> +  ];
> +
>    nativeBuildInputs = [
>      setuptools
> +    setuptools-scm
> +    wheel

Yes, it looks confusing, and I can explain. We use `build` to build a wheel (instead of an sdist), and `setuptools` always needs `wheel` in order to do this. [PEP 517](https://peps.python.org/pep-0517/#get-requires-for-build-wheel) provides a way for a build backend like setuptools to specify any additional dependencies it needs in order to build a wheel, which setuptools does [here](https://github.com/pypa/setuptools/blob/71b355ba8fcbb9341364699375ee786100b3cf75/setuptools/build_meta.py#L354), so it does not need to be listed in pyproject.toml. (In fact, when it is listed in pyproject.toml, it is always included, even for an sdist build, which is unnecessary in this case.)

A normal PEP 517 build would create an isolated virtual environment and download wheel automatically, but in nixpkgs we have to explicitly specify it.
