From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nvidia-settings` app won't launch
Date: Wed, 09 Aug 2023 10:29:29 +0000
Message-ID: <248119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248119
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nvidia's setting app isn't launching anymore after updating the channel and rebuilding recently.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a console
2. Run `nvidia-settings`

### Expected behavior
Nvidia's GUI app should launch without any issues

### Screenshots
\-

### Additional context
Here's the log when I try launching with a terminal:
```sh
$ nvidia-settings 
Aborted (core dumped)
```
nvidia-smi works just fine:
```sh
$ nvidia-smi
Wed Aug  9 15:48:51 2023       
+---------------------------------------------------------------------------------------+
| NVIDIA-SMI 535.86.05              Driver Version: 535.86.05    CUDA Version: 12.2     |
|-----------------------------------------+----------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |         Memory-Usage | GPU-Util  Compute M. |
|                                         |                      |               MIG M. |
|=========================================+======================+======================|
|   0  NVIDIA GeForce MX250           Off | 00000000:02:00.0 Off |                  N/A |
| N/A   47C    P8              N/A / ERR! |      1MiB /  2048MiB |      0%      Default |
|                                         |                      |                  N/A |
+-----------------------------------------+----------------------+----------------------+
                                                                                         
+---------------------------------------------------------------------------------------+
| Processes:                                                                            |
|  GPU   GI   CI        PID   Type   Process name                            GPU Memory |
|        ID   ID                                                             Usage      |
|=======================================================================================|
|    0   N/A  N/A      2062      G   ...5g-gnome-shell-44.2/bin/gnome-shell        0MiB |
+---------------------------------------------------------------------------------------+
```
I've also tried vkcube:
```sh
$ vkcube
Selected GPU 1: NVIDIA GeForce MX250, type: DiscreteGpu
```
However, here's what I've noticed: the driver is no longer visible in the About section of GNOME settings:
![image](https://github.com/NixOS/nixpkgs/assets/113123021/6da349c0-5215-4f2a-b624-4a9219a94497)


### Notify maintainers
@Kiskae
@getchoo 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.05 (Stoat), 23.05.2561.9607b9149c9d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(ashvith): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248119
