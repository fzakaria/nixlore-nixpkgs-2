From: "AdsonCicilioti" <AdsonCicilioti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Laptop muxless nvidia card don't work with 2 displays on PRIME Offload
Date: Fri, 02 Sep 2022 00:34:30 +0000
Message-ID: <189378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189378
X-GitHub-Login: AdsonCicilioti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I still don't have the knowledge to understand how everything works on the "Nix side of the force", but I believe the way the drivers and settings/options to cover device types could improve. Because I don't understand how a Laptop with a muxless GPU can't work in Prime Offload mode, where the integrated graphics work in primary mode, but the Nvidia dGPU is available for Xorg and applications that require it.

On Arch Linux just install the driver, configure some kernel modules (`nvidia` `nvidia_uvm` `nvidia_modeset` `nvidia_drm`) and enable the kernel parameter `options nvidia_drm modeset=1`.
Ready! Laptop will use iGpu all the time. A second HDMI monitor managed directly by the nvidia dGPU will also work just fine.

On Nix I can't reproduce this behavior. I have no advanced knowledge, but here is the part of my `/etc/configuration.nix` file that handles the video issues:

### Steps To Reproduce
```
boot = {
   kernelModules = [ "nvidia" "nvidia_uvm" "nvidia_drm" "nvidia_modeset" ];
   extraModulePackages = [ config.boot.kernelPackages.nvidia_x11 ];
   extraModprobeConfig = ''
      options nvidia NVreg_UsePageAttributeTable=1
      options nvidia NVreg_RegistryDwords="OverrideMaxPerf=0x1"
      options nvidia NVreg_PreserveVideoMemoryAllocations=1 NVreg_TemporaryFilePath=/var/tmp
   '';
   kernelPackages = pkgs.linuxPackages_zen;
};

services.xserver = {
    enable = true;
    videoDrivers = [ "nvidia" ];

    displayManager = {
      gdm = {
        enable = true;
        wayland = false;
      };
   };
   desktopManager.gnome.enable = true;
};

hardware.nvidia.modesetting.enable = true;
hardware.nvidia.powerManagement.enable = true;
hardware.nvidia.prime = {
    ofload.enable = true;
    intelBusId = "PCI:0:2:0";
    nvidiaBusId = "PCI:1:0:0";
};

hardware = {
    opengl = {
      enable = true;
      driSupport = true;
      driSupport32Bit = true;
    };
};
```
### Expected behavior
iGpu as primary graphics and dGpu nvidia making second HDMI/DP monitor work and other applications and games that need it.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"x86_64-linux"`
 - host os: `Linux 5.18.14-zen1, NixOS, 22.05 (Quokka), 22.05.2676.b9fd420fa53`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(balllaz): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189378
