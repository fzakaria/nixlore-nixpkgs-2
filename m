From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Thu, 27 Apr 2023 23:29:15 +0000
Message-ID: <228586.c1526752879@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1526752879
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Vulkan info**
```console
$ nix-shell -p vulkan-tools --run "vulkaninfo | grep '^GPU id'"
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Failed to CreateInstance in ICD 0.  Skipping ICD.
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Failed to CreateInstance in ICD 5.  Skipping ICD.
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Failed to CreateInstance in ICD 6.  Skipping ICD.
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Failed to CreateInstance in ICD 11.  Skipping ICD.
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
GPU id : 2 (llvmpipe (LLVM 15.0.7, 256 bits)):
GPU id : 3 (llvmpipe (LLVM 15.0.7, 256 bits)):
GPU id : 0 (AMD Radeon RX 6800 XT (RADV NAVI21)):
GPU id : 1 (AMD Radeon RX 6800 XT (RADV NAVI21)):
GPU id : 2 (llvmpipe (LLVM 15.0.7, 256 bits)):
GPU id : 3 (llvmpipe (LLVM 15.0.7, 256 bits)):
```

**Config**
```nix
{ config, pkgs, lib, ... }: {
  boot.initrd.kernelModules = [ "amdgpu" ];
  services.xserver.videoDrivers = [ "amdgpu" ]; # Wayland?

  hardware.opengl = {
    # Mesa
    enable = true;

    # Vulkan
    driSupport = true;
  
    extraPackages = with pkgs; [
      # Vulkan
      #amdvlk # Outdated
      
      # VAAPI
      vaapiVdpau
      libvdpau-va-gl
    ];
  };
  
  # HIP
  systemd.tmpfiles.rules = [
    "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.hip}"
  ];

  # Dual GPU
  boot.blacklistedKernelModules = [
    "nouveau" # NVIDIA
  ];
}

```
