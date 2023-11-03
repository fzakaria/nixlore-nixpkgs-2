From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Fri, 03 Nov 2023 17:36:39 +0000
Message-ID: <260745.c1792864734@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1792864734
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`docker run --gpus all --rm nvcr.io/nvidia/pytorch:23.10-py3 nvidia-smi` returns `NVIDIA-SMI 525.125.06   Driver Version: 525.125.06   CUDA Version: 12.2`

`nix-shell -p linuxPackages.nvidia_x11_beta --command nvidia-smi` returns `nvidia-smi: command not found`

re-run `nix build .#onnxruntime` with `--gpus all` returns the same `CUDA driver version is insufficient for CUDA runtime version`
