From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Thu, 14 Sep 2023 12:41:23 +0000
Message-ID: <249259.rc1325890582@nixpkgs.nixlore.dev>
In-Reply-To: <249259.rc1325141844@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev> <249259.rc1325141844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#discussion_r1325890582
X-GitHub-Login: ConnorBaker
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

I don't know that they're standardized, but it's used in Kineto. Well, Kineto at least `CUPTI_INCLUDE_DIR` is -- Kineto has its own `CUDA_cupti_LIBRARY` flag as well: https://github.com/pytorch/kineto/blob/6da7e1799e387d3ed3b003f013c05f377227042c/libkineto/CMakeLists.txt#L56.

Samuel opened a patch for upstream PyTorch (https://github.com/pytorch/pytorch/pull/108847) to propagate these to Kineto's CMake.

I haven't had the opportunity to look into whether `FindCUDAToolkit.cmake` uses it, though that would be interesting to see. If it's not, would you mind creating an issue or something similar and pinging me so we can track it?
