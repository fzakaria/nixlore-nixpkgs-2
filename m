From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Mon, 21 Mar 2022 22:42:09 +0000
Message-ID: <164712.c1074492817@nixpkgs.nixlore.dev>
In-Reply-To: <164712@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#issuecomment-1074492817
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  CUDA appears to need updating

cc @NixOS/cuda-maintainers 

This failure is due to the CUDA version being picked up from the `cudnn` package instead of `cudatoolkit`. It's a bit messy but the latest cuDNN version supported by pytorch v1.10.2 was cudnn v7.6.5 AFAICT. And cudnn 7.6.5 supported at most CUDA 10.1 officially (it seems to unofficially work with CUDA 10.2 as well). In nix we try to enforce the official version constraints as much as possible.

Long story short, try the following in python-packages.nix:
```nix
  pytorch = callPackage ../development/python-modules/pytorch {
    cudaSupport = pkgs.config.cudaSupport or false;
    cudatoolkit = pkgs.cudatoolkit_11;
    cudnn = pkgs.cudnn_8_3_cudatoolkit_11;
  };
```
if that doesn't work, we'll need to figure out the latest version of cuDNN that pytorch supports compiling against. cuDNN v8.3.5 is currently the latest upstream and the latest packaged in nixpkgs. But there are [other options as well](https://cs.github.com/NixOS/nixpkgs/blob/0c3a726c4786f00b440de8158a2b9bfda79e3e3d/pkgs/development/libraries/science/math/cudnn/default.nix?q=cudnn). Don't hesitate to reach out with any questions! I guarantee that the CUDA/cuDNN versions you need are packaged... just a matter of figuring out what works.
