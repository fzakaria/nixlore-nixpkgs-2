From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch: RuntimeError: fft: ATen not compiled with MKL support
Date: Sat, 28 Aug 2021 14:52:01 +0000
Message-ID: <135488.c907637209@nixpkgs.nixlore.dev>
In-Reply-To: <135488@nixpkgs.nixlore.dev>
References: <135488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135488#issuecomment-907637209
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that pytorch requires MKL for `torch.fft` package to work: https://github.com/pytorch/pytorch/issues/29796. By default, LAPACK/BLAS is provided by OpenBLAS. When selecting MKL as the provider:

`shell.nix`:
```
{ nixpkgs ? (fetchTarball "https://github.com/NixOS/nixpkgs/archive/934622990298da37d08e89f62094e4c747cb1037.tar.gz") }:

let
  mklOverlay = self: super: {
    blas = super.blas.override {
      blasProvider = super.mkl;
    };
    lapack = super.lapack.override {
      lapackProvider = super.mkl;
    };
  };
  pkgs = import nixpkgs { overlays = [ mklOverlay ]; };
in pkgs.mkShell {
  buildInputs = with pkgs; [ python3 python3Packages.pytorch ];
}
```
```
% nix-shell

[nix-shell:~]$ python
Python 3.9.6 (default, Jun 28 2021, 08:57:49) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> from torch.fft import fft
>>> torch.__version__
'1.9.0'
>>> fft(torch.arange(4))
tensor([ 6.+0.j, -2.+2.j, -2.+0.j, -2.-2.j])
```

Seems like in PyTorch 1.9.0 the error message just became more informative.
