From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Fri, 25 Aug 2023 03:53:52 +0000
Message-ID: <240498.rc1305103125@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1304383917@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1304383917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1305103125
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -113,13 +113,17 @@ stdenv.mkDerivation {
> [...]
> -    libcusparse # cusparse.h
> +    cuda_cudart.dev # cuda_runtime.h
> +    cuda_cudart.lib # cudart
> +    cuda_cudart.static # cudart_static
> +    libcublas.dev # cublas_v2.h
> +    libcublas.lib # cublas
> +    libcusparse.dev # cusparse.h
> +    libcusparse.lib # cusparse

I think using the explicit attributes is better for our case because we get an error if they're missing. With the family of `get*` functions, we get a default if that specific output isn't found.

I strongly believe we should fail instead of producing an unintended configuration.
