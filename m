From: "dunk1452" <dunk1452@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia hardware video decode/CUDA broke
Date: Thu, 16 Feb 2023 11:37:16 +0000
Message-ID: <216628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216628
X-GitHub-Login: dunk1452
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Attemping to use CUDA for hardware decode on video results in the following:
[00:18:41:607] MPVProcess::parseLine: "[ffmpeg] AVHWDeviceContext: Cannot load libcuda.so.1
[00:18:41:607] MPVProcess::parseLine: "[ffmpeg] AVHWDeviceContext: Could not dynamically load CUDA"

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install latest NVIDIA drivers on nixos-unstable channel
2. Configure media player to use CUDA/hardware decoding
3. Play video

### Expected behaviour
Hardware accelerated decode shouldn't fail. This stopped working after updating recently to latest NVIDIA drivers I believe. I've tried using hardware decode for Jellyfin-media-player and SMplayer both fail.
### Screenshots
![image](https://user-images.githubusercontent.com/21962987/219355028-db24426a-d419-4026-aa3f-0005cbf82440.png)
![image](https://user-images.githubusercontent.com/21962987/219353977-b4076cd6-96d5-4884-819c-a955eadf0471.png)

### Additional context
QEMU virtual environment
GPU: NVIDIA GTX 1070 ti

### Notify maintainers

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.11, NixOS, 23.05 (Stoat), 23.05.20230213.545c7a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(user): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216628
