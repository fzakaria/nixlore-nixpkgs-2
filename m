From: "samuel-f" <samuel-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia Card (Optimus) is sometimes not available
Date: Mon, 14 Mar 2022 20:12:53 +0000
Message-ID: <164158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164158
X-GitHub-Login: samuel-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Sometimes the Nvidia Card is not recognized, i.e.
```console
[user@system:~]$ nvidia-smi
No devices were found
```
I have not observed this happening after reboots alone (if it is working/not working a reboot won't change that) but ~when switching between nixpkgs versions (and rebooting)~ after rebuilding and rebooting, but not consistently. E.g working -> rebuild config with another revision + reboot -> not working -> rebuild config with original revision + reboot -> no longer working. So I don't think it is related to any recent commit.

The only relevant observation I could make is that whenever it is working ```/dev/nvidia0``` is present and whenever it is not working ```/dev/nvidia1``` is present instead. In any case the card is listed with lspci as
```01:00.0 3D controller: NVIDIA Corporation GP108M [GeForce MX150] (rev a1)```.

### Steps To Reproduce
I don't know how to reproduce the issue but this is the Nvidia related part of my configuration:
```
{ pkgs, ... }:    
let     
    prime-run = pkgs.writeShellApplication {    
        name = "prime-run";    
        text = ''    
            export __NV_PRIME_RENDER_OFFLOAD=1    
            export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0    
            export __VK_LAYER_NV_optimus=NVIDIA_only    
            export __GLX_VENDOR_LIBRARY_NAME=nvidia    
            exec -a "$0" "$@"    
        '';    
    };    
in    
{    
    users.users.samuel.packages = [    
        prime-run    
        pkgs.nvtop    
    ];    
    
    services.xserver.videoDrivers = [ "nvidia" ];    
    hardware.nvidia.prime = {    
        offload.enable = true;    
        intelBusId = "PCI:0:2:0";    
        nvidiaBusId = "PCI:1:0:0";    
    };    
    
    nixpkgs.config.allowUnfree = true;    
    
    services.xserver.displayManager.gdm.nvidiaWayland = true;    
    hardware.nvidia.modesetting.enable = true;    
}
```
### Expected behavior
The Nvidia card should always be available.

### Additional context
The device is an Optimus Laptop (Acer Swift SF314-52G).

These are the nvidia related log lines after boot:
```
kernel: Command line: initrd=\efi\nixos\pczzjwhnzwmci14rfljqnf0vq4shg1im-initrd-linux-5.10.109-initrd.efi init=/nix/store/qqyh2945q3vc6z61bwy1q0h4zazyx1ap-nixos-system-xxx-21.11.20220410.e7d63bd/init loglevel=4 nvidia-drm.modeset=1
kernel: Kernel command line: initrd=\efi\nixos\pczzjwhnzwmci14rfljqnf0vq4shg1im-initrd-linux-5.10.109-initrd.efi init=/nix/store/qqyh2945q3vc6z61bwy1q0h4zazyx1ap-nixos-system-xxx-21.11.20220410.e7d63bd/init loglevel=4 nvidia-drm.modeset=1
kernel: nvidia: module license 'NVIDIA' taints kernel.
kernel: nvidia-nvlink: Nvlink Core is being initialized, major device number 240
kernel: nvidia 0000:01:00.0: enabling device (0406 -> 0407)
kernel: nvidia-modeset: Loading NVIDIA Kernel Mode Setting Driver for UNIX platforms  510.60.02  Wed Mar 16 11:17:28 UTC 2022
systemd-udevd[656]: nvidia: Process '/nix/store/00z6kxv40m8aq9rpf1g1sfgn9mfjvhzd-bash-5.1-p8/bin/bash -c 'mknod -m 666 /dev/nvidiactl c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 255'' failed with exit code 1.
kernel: [drm] [nvidia-drm] [GPU ID 0x00000100] Loading driver
kernel: nvidia_uvm: module uses symbols from proprietary module nvidia, inheriting taint.
systemd-modules-load[630]: Inserted module 'nvidia_uvm'
kernel: nvidia-uvm: Loaded the UVM driver, major device number 238.
kernel: [drm] Initialized nvidia-drm 0.0.0 20160202 for 0000:01:00.0 on minor 1
```
### Notify maintainers

@colemickens @baracoder @eadwu

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.103, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164158
