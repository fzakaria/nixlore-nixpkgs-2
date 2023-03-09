From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: magma
Date: Thu, 09 Mar 2023 21:58:38 +0000
Message-ID: <220357.c1462881653@nixpkgs.nixlore.dev>
In-Reply-To: <220357@nixpkgs.nixlore.dev>
References: <220357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220357#issuecomment-1462881653
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something for me to look at later tonight; if it is the case that the increased number of cuda capabilities being targeted is causing the binary to bloat, check that we're using `-Xfatbin -compress-all"`, like PyTorch : https://github.com/pytorch/pytorch/blob/fe05266fda4f908130dea7cbac37e9264c0429a2/CMakeLists.txt#L548. IIRC Magma doesn't set that flag. Also, I remember being unable to find specifically `-Xfatbin` in the NVCC docs.

Since PyTorch also ships binaries targeting a bunch of different CUDA capabilities, their configs are a goldmine of flags we might need to look into.

EDIT: Haven't built with it yet, but it seems like it should fix it. Apache MXNet had the same issue: https://github.com/apache/mxnet/pull/19123.

EDIT2: Reminder to self: if that is the fix, add `-Xfatbin=-compress-all` here: https://github.com/NixOS/nixpkgs/blob/a59944f1c11a5e1a6bd33cad379dae257d4bf40b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix#L52 and here: https://github.com/NixOS/nixpkgs/blob/a59944f1c11a5e1a6bd33cad379dae257d4bf40b/pkgs/development/compilers/cudatoolkit/common.nix#L163
