From: "freemagma" <freemagma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.pytorchWithCuda` build failure on x86_64-linux as of `3058e76a`
Date: Thu, 31 Mar 2022 22:30:43 +0000
Message-ID: <161843.c1085192499@nixpkgs.nixlore.dev>
In-Reply-To: <161843@nixpkgs.nixlore.dev>
References: <161843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161843#issuecomment-1085192499
X-GitHub-Login: freemagma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any progress on this? I am getting a similar thing with `41 errors detected in the compilation of "/build/source/aten/src/ATen/native/cuda/EmbeddingBag.cu".` by building pytorch like this:

```
pytorch = super.pytorch.override {
  cudatoolkit = pkgs.cudatoolkit_11_5;
  cudnn = pkgs.cudnn_8_3_cudatoolkit_11_5;
  magma = pkgs.magma.override { cudatoolkit = pkgs.cudatoolkit_11_5; };
};
```
