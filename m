From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Sat, 26 Mar 2022 20:55:23 +0000
Message-ID: <164333.rc835810991@nixpkgs.nixlore.dev>
In-Reply-To: <164333.rc832495674@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev> <164333.rc832495674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#discussion_r835810991
X-GitHub-Login: samuela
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

Ah, that's v annoying that they don't just follow the `dlopen` standards. A few random things that come to my mind:
* It may be useful to try running with `LD_DEBUG=libs`. Not sure how helpful that will be given that they're looking with non-standard machinery, but worth a shot. If that fails, `LD_DEBUG=all` may be useful. If all else fails, `strace` is the way to go.
* There's nothing wrong with `wrapProgram` per se, just that we can't use `nvidia_x11`. Manually setting `/run/opengl-driver/lib` is totally fair game. It's unfortunate that `addOpenGLRunpath` doesn't work automagically, but that's not the end of the world.
 
Based on your explanation of the situation, I would try something like
```nix
  cudaEnv = buildEnv {
     name = "mathematica-cuda";
     paths = [ cudatoolkit cudatoolkit.lib ];
     pathsToLink = [ "/bin" "/include" "/lib" ];
     postBuild = ''
       ln -s $out/lib $out/lib64
     '';
   };

...

    "--set CUDA_PATH ${cudaEnv}"
    "--set NVIDIA_DRIVER_LIBRARY_PATH /run/opengl-driver/lib/libnvidia-tls.so"
```
EDIT: I see now that this may not work according to your comment:
> I'm not having much luck leaving only CUDA libs in CUDA_PATH and setting NVIDIA_DRIVER_LIBRARY_PATH elsewhere at the moment, so I will have to spend some time probing CUDALink internals again to figure out the best means of separating the two.

AFAIU setting CUDA_PATH and NVIDIA_DRIVER_LIBRARY_PATH separately is how the first version of this PR was written however. Did that version not work as expected?
