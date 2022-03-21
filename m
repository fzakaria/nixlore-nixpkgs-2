From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make cudatoolkit 11.x and cudnn 8.x the default major versions [WIP]
Date: Mon, 21 Mar 2022 22:44:03 +0000
Message-ID: <164820.c1074493925@nixpkgs.nixlore.dev>
In-Reply-To: <164820@nixpkgs.nixlore.dev>
References: <164820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164820#issuecomment-1074493925
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it sounds like upgrading to cudnn 8.3 is useful for the building latest pytorch? Is there any documentation on the pytorch side of things about what versions of cuDNN/CUDA they support?

I'm struggling a bit to find good information but these things seem relevant:

* https://github.com/pytorch/pytorch/blob/v1.10.0/README.md#install-dependencies
```
# CUDA only: Add LAPACK support for the GPU if needed
conda install -c pytorch magma-cuda110  # or the magma-cuda* that matches your CUDA version from https://anaconda.org/pytorch/repo
```

Pytorch 1.11.0 and 1.10.0 both have this in their documentation:

* https://github.com/pytorch/pytorch/blob/v1.10.0/README.md#building-the-image-yourself
* https://github.com/pytorch/pytorch/blob/v1.11.0/README.md#building-the-image-yourself

> The Dockerfile is supplied to build images with CUDA 11.1 support and cuDNN v8.

So I think that suggests it should be possible to build with cudnn v8... :thinking:
