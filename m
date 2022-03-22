From: "armeenm" <armeenm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Tue, 22 Mar 2022 19:17:28 +0000
Message-ID: <164333.rc832541149@nixpkgs.nixlore.dev>
In-Reply-To: <164333.rc832495674@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev> <164333.rc832495674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#discussion_r832541149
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

>Is there a reason not to just get this from `/run/opengl-driver/`?

I'd imagine that should work fine on NixOS, yes.

> Creating a dependency on nvidia_x11 means that users can't bring their own NVIDIA driver. This could cause hiccups when the stable driver doesn't work on their system, either bc it's too old (V100/A100 models) or too new (legacy cards).

Unless I'm mistaken, this will accept any of the nvidia_x11* packages, not just the stable version.

>I'm also not sure how this will work on non-NixOS machines.

I'm hoping that If the provided nvidia_x11 package version matches the installed driver, everything will work out, but I don't currently have a machine to test this theory with.
