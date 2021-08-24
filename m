From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch: RuntimeError: fft: ATen not compiled with MKL support
Date: Tue, 24 Aug 2021 00:03:58 +0000
Message-ID: <135488.c904216398@nixpkgs.nixlore.dev>
In-Reply-To: <135488@nixpkgs.nixlore.dev>
References: <135488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135488#issuecomment-904216398
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of https://github.com/NixOS/nixpkgs/commit/99967a54d893b9742b38809ccfe3172b6918bdef, I get the following error instead:
```
❯ NIX_PATH=.. ns -p python3 python3Packages.pytorch

[nix-shell:~/dev/nixpkgs]$ python
Python 3.9.6 (default, Jun 28 2021, 08:57:49) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> from torch.fft import fft
>>> fft(torch.arange(4))
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
RuntimeError: fft: ATen not compiled with MKL support
>>> 
```
