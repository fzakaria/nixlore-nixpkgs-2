From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: 0.5.1 -> 0.6.0
Date: Wed, 16 Nov 2022 18:22:20 +0000
Message-ID: <201237.rc1024357657@nixpkgs.nixlore.dev>
In-Reply-To: <201237.patch.a29510ba1a8d@nixpkgs.nixlore.dev>
References: <201237@nixpkgs.nixlore.dev> <201237.patch.a29510ba1a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201237#discussion_r1024357657
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -13,13 +13,19 @@
> [...]
>      cd tools/pythonpkg
> -    substituteInPlace setup.py --replace "multiprocessing.cpu_count()" "$NIX_BUILD_CORES"
> +
> +    # 1. let nix control build cores
> +    # 2. unconstrain setuptools_scm version
> +    substituteInPlace setup.py \
> +      --replace "multiprocessing.cpu_count()" "$NIX_BUILD_CORES" \
> +      --replace "setuptools_scm<7.0.0" "setuptools_scm"

This should happen in `postPatch`, not `preConfigure`.
