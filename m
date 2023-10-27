From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Fri, 27 Oct 2023 20:43:47 +0000
Message-ID: <260745.c1783491268@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1783491268
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using docker nixos/nix on a Ubuntu machine, and I have no root permission on Ubuntu. When I run onnxruntime tests in docker, it occures CUDA driver version is insufficient for CUDA runtime version. I have tried cudaPackages_12_0 instead of cudaPackages and got the same fault.

The error message means, iirc, one of the two things: either the program has failed to find the `libcuda.so` userspace driver, or it has found one but it's too old (use can always use the newer driver even with the old cudaPackages, but cudaPackages set a lowerbound on the driver version you can use).

How do you run your docker containers? Do use pass something like `--gpus all`?

- Verify whether you have access to the GPUs when you start containers from NGC images: `docker run --gpus all --rm nvcr.io/nvidia/pytorch:23.10-py3 nvidia-smi`
- Verify if Nix-built programs have access to the GPUs inside your docker container: `docker run --gpus all --rm nixos/nix NIXPKGS_ALLOW_UNFREE=1 nix-shell -p linuxPackages.nvidia_x11_beta --command nvidia-smi` (I hallucinated this command, it's probably wrong)
- If they don't, try running `LD_DEBUG=libs nvidia-smi |& grep libcuda.so` inside the container and see where it tries to load the driver from
