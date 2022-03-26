From: "armeenm" <armeenm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Sat, 26 Mar 2022 13:05:40 +0000
Message-ID: <164333.rc835763028@nixpkgs.nixlore.dev>
In-Reply-To: <164333.rc832495674@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev> <164333.rc832495674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#discussion_r835763028
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -103,6 +119,9 @@ in stdenv.mkDerivation {
>      "--set USE_WOLFRAM_LD_LIBRARY_PATH 1"
>      # Fix xkeyboard config path for Qt
>      "--set QT_XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb"
> +  ] ++ lib.optionals cudaSupport [
> +    "--set CUDA_PATH ${cudaEnv}"
> +    "--set NVIDIA_DRIVER_LIBRARY_PATH ${cudaEnv}/lib/libnvidia-tls.so"

I should mention first and foremost that CUDALink (to my knowledge) doesn't utilize the dynamic linker to find CUDA or the Nvidia driver, so rpaths, `LD_LIBRARY_PATH` etc. won't have any effect. Rather, it searches common locations (e.g. /opt for CUDA, /usr/lib for Nvidia driver) and lastly falls back to `CUDA_PATH` and `NVIDIA_DRIVER_LIBRARY_PATH` (which are not colon-separated lists like e.g. `PATH`). It does *also* look for the Nvidia driver under `CUDA_PATH` which is why I bundled them all together in this PR.
I'm not having much luck leaving only CUDA libs in `CUDA_PATH` and setting `NVIDIA_DRIVER_LIBRARY_PATH` elsewhere at the moment, so I will have to spend some time probing CUDALink internals again to figure out the best means of separating the two.
