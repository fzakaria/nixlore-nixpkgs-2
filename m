From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytorch: RuntimeError: fft: ATen not compiled with MKL support
Date: Tue, 24 Aug 2021 00:01:23 +0000
Message-ID: <135488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135488
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `torch.fft` module seems to be missing in the pytorch derivation.

### Steps To Reproduce
Steps to reproduce the behavior:
```python
#! /usr/bin/env nix-shell
#! nix-shell -i python -p python3 python3Packages.pytorch
import torch
from torch.fft import fft
fft(torch.arange(4))
```
```
❯ ./mkl_bug.py
Traceback (most recent call last):
  File "./mkl_bug.py", line 5, in <module>
    from torch.fft import fft
ModuleNotFoundError: No module named 'torch.fft'
```
### Expected behavior
The torch.fft module to be available.

### Screenshots
n/a

### Additional context
Add any other context about the problem here.

### Notify maintainers

@danieldk @teh @thoughtpolice @tscholak

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.100, NixOS, 20.09.3301.42809feaa9f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3301.42809feaa9f, nix-ld"`
 - channels(skainswo): `"home-manager-20.09, nixpkgs-unstable-21.11pre292293.84aa23742f6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
~Although I'm checked out and building on 99967a54d893b9742b38809ccfe3172b6918bdef.~

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.pytorch
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135488
