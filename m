From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Tue, 24 Oct 2023 22:45:05 +0000
Message-ID: <260745.rc1370899989@nixpkgs.nixlore.dev>
In-Reply-To: <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1370899989
X-GitHub-Login: SomeoneSerge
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

I don't remember if I asked before, but did you check if this works without `symlinkJoin`? The use of `symlinkJoin` for cuda stuff is an unfortunate artifact of certain packages' build scripts (e.g. tensorflow and bazel) which has many adverse side effects
