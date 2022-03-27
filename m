From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Sun, 27 Mar 2022 01:34:44 +0000
Message-ID: <164333.rc835833345@nixpkgs.nixlore.dev>
In-Reply-To: <164333.rc832495674@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev> <164333.rc832495674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#discussion_r835833345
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

A [document](https://reference.wolfram.com/language/CUDALink/tutorial/Setup.html#10897850) exists about setting up a custom-installed CUDA; however, it did not work as expected by not creating a combination like `cudaEnv` and setting those variables separately in my testing too.
