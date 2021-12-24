From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jellyfin: NVENC transcoding does not work
Date: Fri, 24 Dec 2021 14:05:03 +0000
Message-ID: <152008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152008
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When enabling transcoding via NVENC I get the error below (see screenshots)

I looked further into the transcoding logs and found that ffmpeg is erroring with this message:
 `[AVHWDeviceContext @ 0xa52500] cu->cuInit(0) failed -> CUDA_ERROR_NO_DEVICE: no CUDA-capable device is detected`.
 
I remember NVENC transcoding in the past.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable jellyfin
2. Enable NVENC playback transcoding
3. Play a video which requires transcoding

### Expected behavior
Playback working with transcoding happening on the GPU instead of the CPU.

### Screenshots
![image](https://user-images.githubusercontent.com/56614642/147357430-f2ac8925-7431-4082-a881-d211d2e82686.png)

![image](https://user-images.githubusercontent.com/56614642/147357703-6f21239e-cd75-4bce-95f5-1f807b48452e.png)
### Additional context
I have an Nvidia GTX 950.
`nvidia-smi` output: (see screenshots:

### Notify maintainers
@minijackson @purcell @jojosch @nyanloutre 

### Metadata

```console
[kranzes@pongo ~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.10, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `""`
 - channels(kranzes): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152008
