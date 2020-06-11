From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia prime offload does not seem to work with wayland
Date: Thu, 11 Jun 2020 18:27:28 +0000
Message-ID: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I configured nvidia prime offload according to https://nixos.wiki/wiki/Nvidia including the offload script.
When I run vkcube, either with or without setting the offload parameters, it does not work.

**To Reproduce**
Steps to reproduce the behavior:
1. nvidia-offload vkcube
2. check nvidia-smi if any process is using the gpu

**Expected behavior**
You see that the GPU is beeing used, either by process or by power usage.

**Additional context**
I am trying this using wayland with sway, I don't know it this is relevant.

Graphics cards:
- 00:02.0 VGA compatible controller: Intel Corporation UHD Graphics 630 (Mobile)
- 01:00.0 VGA compatible controller: NVIDIA Corporation TU106M [GeForce RTX 2070 Mobile] (rev a1)

Nvidia driver:
Driver Version: 440.82 

Affecting config:
```
let
  nvidia-offload = pkgs.writeShellScriptBin "nvidia-offload" ''
    export __NV_PRIME_RENDER_OFFLOAD=1
    export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
    export __GLX_VENDOR_LIBRARY_NAME=nvidia
    export __VK_LAYER_NV_optimus=NVIDIA_only
    exec -a "$0" "$@"
  '';
in
[...]
  hardware.nvidia = {
    powerManagement.enable = true;
    modesetting = true;
    #nvidiaPersistenced.enable = false;
    prime = {
      nvidiaBusId = "PCI:1:0:0";
      intelBusId = "PCI:0:2:0";
      offload.enable = true;
      #sync.enable = true;
    };
  };
[...]
services.xserver.videoDrivers = [ "modeset" "nvidia" ];


```

**Notify maintainers**

@eadwu as he commited the last change
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.16, NixOS, 20.09pre228622.029a5de0839 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre228622.029a5de0839"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- kernelPackages.nvidia_x11
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90152
