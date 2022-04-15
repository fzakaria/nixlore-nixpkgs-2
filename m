From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 19:47:57 +0000
Message-ID: <168748.rc851463293@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851458404@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851458404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851463293
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -66,20 +75,18 @@ in stdenv.mkDerivation {
> [...]
> -  # Set RUNPATH so that libcuda in /run/opengl-driver(-32)/lib can be found.
> -  # See the explanation in addOpenGLRunpath.
> +  # Otherwise autoPatchelf forgets $ORIGIN
>    postFixup = ''
> -    for lib in $out/lib/lib*.so; do
> -      addOpenGLRunpath $lib
> -    done
> +    patchelf $out/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so

The test is smth like

```python
#! /usr/bin/env nix-shell
#! nix-shell -i python -p "(import ./. { config = { allowUnfree = true; cudaSupport = true; }; }).python3.withPackages (ps: with ps; [ pytorch ])"

import torch

a = torch.randn(1, 3, 128, 128, device="cuda")
torch.nn.functional.conv2d(a, torch.randn(1, 3, 2, 2, device="cuda"))
```
