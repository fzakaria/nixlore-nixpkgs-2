From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Wed, 13 Sep 2023 22:38:06 +0000
Message-ID: <249259.rc1325141844@nixpkgs.nixlore.dev>
In-Reply-To: <249259.patch.b0bd1943b329@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev> <249259.patch.b0bd1943b329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#discussion_r1325141844
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -160,6 +143,12 @@ in buildPythonPackage rec {
> [...]
>      # pthread support.
>      ./pthreadpool-disable-gcd.diff
> +  ] ++ lib.optionals stdenv.isLinux [
> +    # Propagate CUPTI to Kineto by overriding the search path with environment variables.
> +    (fetchpatch {
> +      url = "https://github.com/pytorch/pytorch/pull/108847/commits/7ae4d7c0e2dec358b4fe81538efe9da5eb580ec9.patch";
> +      hash = "sha256-skFaDg98xcJqJfzxWk+qhUxPLHDStqvd0mec3PgksIg=";
> +    })

Are `CUPTI_LIBRARY_DIR`/`CUPTI_INCLUDE_DIR` "standard" names somewhere? Is cupti not handled by `FindCUDAToolkit.cmake`? (if it is, maybe we should be opening a PR against kineto instead, and fixing its findcudatoolkit support)
