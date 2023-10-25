From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Wed, 25 Oct 2023 05:05:46 +0000
Message-ID: <260745.rc1371159383@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1370899989@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1370899989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1371159383
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -74,9 +81,43 @@ let
> [...]
> +
> +  cuda-native-redist = symlinkJoin {
> +    name = "cuda-native-redist-${cudaVersion}";
> +    paths = with cudaPackages; [
> +      cuda_cudart # cuda_runtime.h cuda_runtime_api.h
> +      cuda_nvcc
> +    ] ++ cuda-common-redist;
> +  };

`buildInputs` and `nativeBuildInputs` doesn't need `symlinkJoin`. But `-Donnxruntime_CUDA_HOME=${cuda.cuda-redist}` requires a symlinkJoin to pass a path to CMake, or I wonder if there's a better solution.
