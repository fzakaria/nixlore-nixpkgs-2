From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU support broken in LXC/LXD
Date: Fri, 03 Mar 2023 23:43:30 +0000
Message-ID: <161431.c1454270803@nixpkgs.nixlore.dev>
In-Reply-To: <161431@nixpkgs.nixlore.dev>
References: <161431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161431#issuecomment-1454270803
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time looking into this. While I haven't tested the example code, it does look like it may work for fixing the `nvidia.runtime` option.

That said, the GPU will technically work without `nvidia.runtime=true` as that just *Controls whether to pass the host NVIDIA and CUDA runtime libraries into the instance*

I was able to get a successful connection to the host GPU with the following steps:
1. `lxc config device add mycontainer gpu gpu`
2. Inside mycontainer: `NIXPKGS_ALLOW_UNFREE=1 nix shell nixpkgs#linuxKernel.packages.linux_6_1.nvidia_x11 --impure`

This means you have to manage the runtime separately. I will come back after I have a chance to test the `nvidia.runtime` support fully.
