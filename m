From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sun, 12 Nov 2023 18:26:37 +0000
Message-ID: <260745.c1807203797@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1807203797
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-shell -p linuxPackages.nvidia_x11_beta --command nvidia-smi returns nvidia-smi: command not found

This can't be right, there's a `bin/nvidia-smi` in `nvidia_x11_beta`: `/nix/store/qb1pyk24lzy983j9wb4jx89w4nv59n2r-nvidia-x11-545.29.02-6.1.62-bin/bin/nvidia-smi`

The error you should be getting (if any) is `Driver/library version mismatch` because `linuxPackages` is probably different from your system's `config.boot.kernelPackages`

When you try to use cuda apps from nixpkgs inside a docker container, you need to ensure that the `libcuda.so` and `libnvidia-ml.so` from your host system are mounted into `/run/opengl-driver/lib`. The `--gpus all` option mounts them, I think, but somewhere else.
