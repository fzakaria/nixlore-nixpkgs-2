From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Sun, 27 Mar 2022 06:56:25 +0000
Message-ID: <164333.rc835861073@nixpkgs.nixlore.dev>
In-Reply-To: <164333.rc832495674@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev> <164333.rc832495674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#discussion_r835861073
X-GitHub-Login: herberteuler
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

Yes I tried setting `CUDA_LIBRARY_PATH`. But I was testing the patch, so my attempt did not involve using drivers from `/run/opengl-driver`, but instead used `nvidia_x11`. That combination failed at `InstallCUDA[]`, even if the driver versions match.
