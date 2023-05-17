From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Wed, 17 May 2023 20:27:12 +0000
Message-ID: <232458.c1552028743@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-1552028743
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't check the gui, but running this on a remote machine doesn't result in any crashes for me:

```console
❯ nix shell --impure --expr 'with import (builtins.getFlake github:NixOS/nixpkgs/master) { config.allowUnfree = true; config.cudaSupport = true; }; cudaPackages.cudatoolkit' --command 'nsys-ui'
OpenGL version: "3.1 Mesa 18.1.9 (git-f57f37f3ba)"
```

Side note: it's preferable to use redist `cudaPackages` instead of `cudatoolkit = cudaPackages.cudatoolkit`

Side note 2: which actually seems to be broken, now that I look at it

```console
❯ nix shell --impure --expr 'with builtins; with import (getFlake github:NixOS/nixpkgs/master) { config = { allowUnfree = true; cudaSupport = true; }; }; cudaPackages.nsight_systems' --command 'nsys-ui'
Error: Nsight Systems #VERSION_RSPLIT# hasn't been installed with CUDA Toolkit #CUDA_MAJOR#.#CUDA_MINOR#
```
