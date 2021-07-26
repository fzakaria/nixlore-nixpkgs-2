From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-docker fails when intel-driver is used for xserver because libnvidia-ml.so.1 is not found
Date: Mon, 26 Jul 2021 21:22:44 +0000
Message-ID: <131608.c887037057@nixpkgs.nixlore.dev>
In-Reply-To: <131608@nixpkgs.nixlore.dev>
References: <131608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131608#issuecomment-887037057
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! Adding the extraPackages solved the issue! Thank you so much. I had to workaround one additional [bug](https://github.com/NixOS/nixpkgs/issues/127146) and am now facing one final small issue:

`nvidia-smi `does not appear in the PATH of the "nvidia/cuda:11.2.1-base" image. Running
```
[I] moritz@moxps ~> docker run -ti --gpus all -v '/run/current-system/sw/bin:/tmpbin/cuda:ro'  nvidia/cuda:11.2.1-base bash
root@b8e248d41320:/# find / | grep nvidia-smi
<no results
```
I'll quickly reboot with nvidia-drivers enabled for xserver to see if this works around the issue.

Update: Indeed, similar to the initial error (libnvidia-ml.so.1 missing), nvidia-smi is only missing when intel drivers (instead of nvidia drivers) are activated. This time, the reason is that the directory `/run/nvidia-docker/bin/` does not exist.

The directory is explicitly mapped in the patch-file `nixpkgs/pkgs/applications/virtualization/libnvidia-container/libnvc-ldconfig-and-path-fixes.patch` and contains the following binaries:
```
[I] moritz@moxps ~> ls /run/nvidia-docker/bin/
nvidia-cuda-mps-control  nvidia-cuda-mps-server  nvidia-debugdump  nvidia-smi
```
A possible fix could be to replace the path  "/run/nvidia-docker/bin/" (which is patched into src/nvc_info.c)  with the nix-store path containing the nvidia-smi binary in the `libnvidia-container` derivative. Do you think there is a simpler way?
