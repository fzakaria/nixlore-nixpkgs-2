From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.{jax,jaxlib,jaxlib-bin}: 0.4.17 -> 0.4.18
Date: Fri, 13 Oct 2023 00:53:45 +0000
Message-ID: <259744.c1760602931@nixpkgs.nixlore.dev>
In-Reply-To: <259744@nixpkgs.nixlore.dev>
References: <259744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259744#issuecomment-1760602931
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was it intended to change from the CUDA11 build to the CUDA12 build? The NixOS default `cudaPackages` is still on 11.8 right now (https://github.com/NixOS/nixpkgs/issues/222778), so I had to do some `strace`-sleuthing to figure out why `libcudart.so` wasn't being found.

At the very least, the version check should be updated:
https://github.com/NixOS/nixpkgs/blob/f99e5f03cc0aa231ab5950a15ed02afec45ed51a/pkgs/development/python-modules/jaxlib/bin.nix#L39

After adding `pkgs.cudaPackages_12_2.{cudatoolkit,libcufft,libcusolver}` I'm running into this error: `CUDA backend failed to initialize: Found cuSOLVER version 11500, but JAX was built against version 11502, which is newer. The copy of cuSOLVER that is installed must be at least as new as the version against which JAX was built.`

Test and workaround
`configuration.nix`:
```nix
  programs.nix-ld = {
    enable = true;
    libraries = lib.mkOptionDefault [
      pkgs.cudaPackages_12_2.cuda_cudart
      pkgs.cudaPackages_12_2.libcufft
      pkgs.cudaPackages_12_2.libcusolver
    ];
  };
```
```sh
TF_CPP_MIN_LOG_LEVEL=0 LD_LIBRARY_PATH="/run/current-system/sw/share/nix-ld/lib" PATH="$PATH:/run/current-system/sw/bin" python -c "import jax; print(jax.devices())"
```
A quick override workaround:
```nix
(jaxlib-bin.overridePythonAttrs {
  src = fetchurl {
    url = "https://storage.googleapis.com/jax-releases/cuda11/jaxlib-0.4.18+cuda11.cudnn86-cp310-cp310-manylinux2014_x86_64.whl";
    hash = "sha256-Xe6iOpSdWIot9EO5MDE9xzdgPxx+Odqpt9oHzyytGVc=";
  };
})
```
