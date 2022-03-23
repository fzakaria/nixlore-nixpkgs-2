From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Wed, 23 Mar 2022 22:03:30 +0000
Message-ID: <164333.rc833759331@nixpkgs.nixlore.dev>
In-Reply-To: <164333.rc832495674@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev> <164333.rc832495674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#discussion_r833759331
X-GitHub-Login: SomeoneSerge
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

I see. I don't know anything about how mathematica is packaged and deployed, so maybe you'll help. Are you sure mathematica needs the graphics driver to be in `CUDA_PATH`? What happens if you leave only the cuda libraries in `CUDA_PATH`, but either

- manually `patchelf` all mathematica's executables and libraries to prefix `RPATH` with `/run/opengl-driver/lib`? Something like https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/development/libraries/science/math/nccl/default.nix#L34 (arbitrary chunk of code I found with github search)
- or prepend `/run/opengl-driver/lib` in `--prefix LD_LIBRARY_PATH` in `wrapProgramFlags`?
