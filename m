From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Thu, 24 Aug 2023 14:00:22 +0000
Message-ID: <240498.rc1304383917@nixpkgs.nixlore.dev>
In-Reply-To: <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1304383917
X-GitHub-Login: SomeoneSerge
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

IIRC there was an argument for using `lib.getDev pkg` instead of direct `pkg.dev`
