From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: unstable-2021-04-29 -> unstable-2023-04-13
Date: Thu, 17 Aug 2023 00:32:52 +0000
Message-ID: <249554.rc1296559175@nixpkgs.nixlore.dev>
In-Reply-To: <249554.rc1296233497@nixpkgs.nixlore.dev>
References: <249554@nixpkgs.nixlore.dev> <249554.rc1296233497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249554#discussion_r1296559175
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpu-burn/default.nix b/pkgs/applications/misc/gpu-burn/default.nix
> @@ -1,45 +1,64 @@
> [...]
> +  cudapath = symlinkJoin {
> +    name = "cuda-deps";
> +    paths = with cudaPackages; [
> +      cuda_cudart
> +      cuda_nvcc
> +      libcublas
> +    ];
> +  };

Aw. Two candidates maybe are `/run/opengl-driver/lib/libnvidia-ptxjitcompiler.so` and the  (no idea, just that the name sounds similar) `lib/libnvptxcompiler_static.a` from `cuda_nvcc`. The latter will be split out from the rest of cuda_nvcc by https://github.com/NixOS/nixpkgs/pull/240498, and the former should have been handled by the autoAddOpenGLRunpathHook?
