From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] USE_SYSTEM_PYBIND11 instead of USE_SYSTEM_BIND11 in torch
Date: Wed, 23 Aug 2023 16:43:39 +0000
Message-ID: <250632.c1690293303@nixpkgs.nixlore.dev>
In-Reply-To: <250632@nixpkgs.nixlore.dev>
References: <250632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250632#issuecomment-1690293303
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 250632 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; cudaSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 10 packages marked as broken and skipped:
> * piper-train
> * piper-train.dist
> * python310Packages.pymanopt
> * python310Packages.pymanopt.dist
> * python310Packages.qiskit
> * python310Packages.qiskit-machine-learning
> * python310Packages.qiskit-machine-learning.dist
> * python310Packages.qiskit.dist
> * python311Packages.pymanopt
> * python311Packages.pymanopt.dist
> 
> 84 packages failed to build:

Does this mean there was a breakage? Picked one from the "fail to build" list and trying

```
nix-build -A python3Packages.torchWithRocm
```

on current HEAD now.
