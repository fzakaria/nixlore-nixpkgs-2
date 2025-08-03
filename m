From: "esp0xdeadbeef" <esp0xdeadbeef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Sun, 03 Aug 2025 00:42:24 +0000
Message-ID: <199024.c3146882603@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-3146882603
X-GitHub-Login: esp0xdeadbeef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I'm running into the same issue — GNOME and KDE launch fine, but i3 and Sway fail to start.  
Does anyone have a working configuration they can share?


Edit:  
It seems to work with i3, not sway, only when an external display is connected. If I try to run i3 on the laptop's internal display alone, it blackscreens.

This setup is based on NixOS flakes, and here's the `nvidia.nix` module I’m currently using:

```nixos
{ config, pkgs, lib, inputs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  # Load NVIDIA modules in the initrd so they're available early
  boot.initrd.kernelModules = [
    "nvidia"
    "nvidia_modeset"
    "nvidia_uvm"
    "nvidia_drm"
  ];
  boot.extraModulePackages = [ config.boot.kernelPackages.nvidiaPackages.stable ];

  # NVIDIA driver configuration
  hardware.nvidia = {
    open = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    nvidiaSettings = true;
    prime = {
      intelBusId = "PCI:00:02:0";
      nvidiaBusId = "PCI:01:00:0";
    };
  };

  # Install CUDA and NVIDIA utilities
  environment.systemPackages = with pkgs; [
    cudaPackages.cudatoolkit
    config.boot.kernelPackages.nvidia_x11
  ];

  # Enable the X server with Intel and NVIDIA drivers
  services.xserver = {
    enable = true;
    videoDrivers = [ "i915" "nvidia" ];
    config = ''
      Section "ServerLayout"
        Identifier "layout"
        Screen "nvidia" 0 0
      EndSection

      Section "Module"
        Load "modesetting"
        Load "glx"
      EndSection

      Section "Device"
        Identifier "nvidia"
        Driver "nvidia"
        BusID "PCI:1:0:0"
        Option "AllowEmptyInitialConfiguration"
      EndSection

      Section "Device"
        Identifier "intel"
        Driver "modesetting"
        Option "AccelMethod" "sna"
      EndSection

      Section "Screen"
        Identifier "nvidia"
        Device "nvidia"
        DefaultDepth 24
        Option "AllowEmptyInitialConfiguration"
        SubSection "Display"
          Depth 24
          Modes "nvidia-auto-select"
        EndSubSection
      EndSection

      Section "Screen"
        Identifier "intel"
        Device "intel"
      EndSection
    '';
  };

  # Enable OpenGL support including 32-bit libraries
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # Docker with NVIDIA runtime (optional)
  virtualisation.docker = {
    enable = true;
    enableOnBoot = true;
    package = pkgs.docker;
    extraOptions = ''
      --add-runtime=nvidia=/run/nvidia/driver
    '';
  };
}
```

Maybe we can use this hack:
https://github.com/NixOS/nixos-hardware/blob/cc66fddc6cb04ab479a1bb062f4d4da27c936a22/lenovo/thinkpad/p16s/intel/gen2/default.nix

Nevermind back to the crash if screen res changes, and crashes fully on sway.
