From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using both virtualisation.docker.rootless.enable and virtualisation.docker.enableNvidia fails
Date: Tue, 28 Mar 2023 09:19:43 +0000
Message-ID: <223538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223538
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am trying to use an Nvidia GPU in a rootless docker install.
This seems possible as per https://github.com/NVIDIA/nvidia-docker/issues/1155.

### Steps To Reproduce

Steps to reproduce the behavior:
1. ensure `virtualisation.docker.rootless.enable = true;` and `virtualisation.docker.enableNvidia = true;`
2. `nixos-rebuild switch ...`
3. `docker run --runtime=nvidia --rm nvidia/cuda:10.0-base nvidia-smi` fails

### Expected behavior

Currently this feature seems available if `cgroups` are disabled in `/etc/nvidia-container-runtime/config.toml` (with `no-cgroups = true`), I expected that https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/applications/virtualization/nvidia-container-runtime/default.nix would set this option.

### Screenshots

```console
❯ docker run --runtime=nvidia --rm nvidia/cuda:10.0-base nvidia-smi
docker: Error response from daemon: Unknown runtime specified nvidia.
See 'docker run --help'.

❯ sudo docker run --runtime=nvidia --rm nvidia/cuda:10.0-base nvidia-smi
Tue Mar 28 09:07:42 2023
+-----------------------------------------------------------------------------+
| NVIDIA-SMI 525.89.02    Driver Version: 525.89.02    CUDA Version: 12.0     |
|-------------------------------+----------------------+----------------------+
| GPU  Name        Persistence-M| Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp  Perf  Pwr:Usage/Cap|         Memory-Usage | GPU-Util  Compute M. |
|                               |                      |               MIG M. |
|===============================+======================+======================|
|   0  NVIDIA GeForce ...  Off  | 00000000:01:00.0 Off |                  N/A |
| N/A   42C    P8     3W /  35W |      4MiB /  4096MiB |      0%      Default |
|                               |                      |                  N/A |
+-------------------------------+----------------------+----------------------+

+-----------------------------------------------------------------------------+
| Processes:                                                                  |
|  GPU   GI   CI        PID   Type   Process name                  GPU Memory |
|        ID   ID                                                   Usage      |
|=============================================================================|
+-----------------------------------------------------------------------------+
```

### Additional context

I have tried to add the `no-cgroups` option through a flake overlay to modify the `nvidia-container-runtime` `postinstall` behavior but I am not proficient enough in Nix flakes to make this work.

### Notify maintainers

@lovesegfault
@zowoq

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.20, NixOS, 23.05 (Stoat), 23.05.20230319.812b74c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223538
