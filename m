From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Fri, 05 Aug 2022 03:10:31 +0000
Message-ID: <185124.rc938406166@nixpkgs.nixlore.dev>
In-Reply-To: <185124.rc937730360@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev> <185124.rc937730360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#discussion_r938406166
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -83,6 +83,10 @@ buildPythonPackage rec {
>      export PYARROW_PARALLEL=$NIX_BUILD_CORES
>    '';
>  
> +  # Builds the package twice: once for build_ext and once for bdist_wheel. This
> +  # seems to be the only way to run the tests
> +  setupPyBuildFlags = [ "--inplace" ];

As I understand, pytest is loading [`pyarrow/tests/conftest.py`](https://github.com/apache/arrow/blob/apache-arrow-9.0.0/python/pyarrow/tests/conftest.py), which relatively imports [`pyarrow/conftest.py`](https://github.com/apache/arrow/blob/apache-arrow-9.0.0/python/pyarrow/conftest.py) (introduced in 9.0.0 by [3b92f0279dd6](https://github.com/apache/arrow/commit/3b92f0279dd69b1120b1623cf1e98f8b559f7762)), but the sources are removed by the `preCheck`.
