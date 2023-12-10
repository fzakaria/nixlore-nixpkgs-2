From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcuda.so: driver mismatch on nixos-rebuild switch
Date: Sun, 10 Dec 2023 11:09:14 +0000
Message-ID: <255070.c1848932864@nixpkgs.nixlore.dev>
In-Reply-To: <255070@nixpkgs.nixlore.dev>
References: <255070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255070#issuecomment-1848932864
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's one more thing we've missed: `nixos-rebuild switch` doesn't _actually_ break CUDA all that often (I think the heuristic is that `libcuda.so` needs be at least as new as the kernel module, and it's usually OK if it's newer), but it currently does break `nvidia-smi` which comes from the `nvidia_x11`. E.g. right now I'm seeing:

```
❯ nvidia-smi
Failed to initialize NVML: Driver/library version mismatch
NVML library version: 545.29
❯ nix run -f ./. --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; allowUnfree = true; }' -L cudaPackages.saxpy
Start
Runtime version: 11080
Driver version: 12030
Host memory initialized, copying to the device
Scheduled a cudaMemcpy, calling the kernel
Scheduled a kernel call
Max error: 0.000000
```
