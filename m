From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torch: incorrect pybind option used during build
Date: Mon, 21 Aug 2023 17:46:13 +0000
Message-ID: <239215.c1686767009@nixpkgs.nixlore.dev>
In-Reply-To: <239215@nixpkgs.nixlore.dev>
References: <239215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239215#issuecomment-1686767009
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that this is related: when I create a python environment with both `torch` and `pybind11` in it:

```nix
  packages = let pythonDevEnv = python3.withPackages (pyPkgs: with pyPkgs; [ torchWithCuda pybind11 ]);
```

I am running into a collision like this:

```
warning: creating dangling symlink `/nix/store/cbzl659i5b86jdn8iwibjpz1pr1ymvqj-python3-3.10.11-env//include/python3.10/python3.10m' -> `/nix/store/lwzzgbnj41d657lpxczk
6l5f7d5zcnj1-python3-3.10.11/include/python3.10/python3.10m' -> `../python3.10m'
error: collision between `/nix/store/1wan18dqk50qs3a6mna4lnr3wlwh62xc-python3.10-torch-2.0.1-dev/include/pybind11/cast.h' and `/nix/store/m78gq5l1bnpb0q5q14pxbdcq37vpik
ix-python3.10-pybind11-2.10.4/include/pybind11/cast.h
```

The hypothesis is that torch was using its own pybind11 instead of the "system" pybind11, leading to this collision.
