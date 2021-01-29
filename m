From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Fri, 29 Jan 2021 12:09:52 +0000
Message-ID: <100519.c769768148@nixpkgs.nixlore.dev>
In-Reply-To: <100519@nixpkgs.nixlore.dev>
References: <100519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519#issuecomment-769768148
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly, thank you @Baughn for putting this together. I'm using this PR to get NVIDIA PRIME working on my HP Pavilion Gaming 15-ec1047ax.

I have an AMD Renoir-based iGPU and an NVIDIA GeForce GTX 1650 dGPU. The internal display is connected to the iGPU and the HDMI port is connected to the dGPU. Here's my annotated configuration:

```
{ config, pkgs, lib, ... }:

{
 
  boot = {
    # Support for the iGPU was added in Linux 5.10
    kernelPackages = pkgs.linuxPackages_latest;
    # The nouveau driver causes xorg to crash.
    blacklistedKernelModules = [ "nouveau" "nvidiafb" ];
    
  environment.systemPackages = with pkgs; [
    # A script to utilize offloading rendering to the dGPU.
    (pkgs.writeShellScriptBin "nvidia-offload" ''
      export __NV_PRIME_RENDER_OFFLOAD=1
      export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
      export __GLX_VENDOR_LIBRARY_NAME=nvidia
      export __VK_LAYER_NV_optimus=NVIDIA_only
      exec -a "$0" "$@"
    '')  
  ];

  # Enable sound via ALSA. PulseAudio doesn't work well on this system.
  # Set the default audio device to the integrated interface, rather than NVIDIA's HDMI.
  sound = {
    enable = true;
    extraConfig = ''
      defaults.pcm.card 1
      defaults.ctl.card 1
    '';
  };

  environment.variables = {
    # VAAPI and VDPAU config for accelerated video.
    # Using the iGPU (AMD) because I can't get it to work with the dGPU.
    "VDPAU_DRIVER" = "radeonsi";
    "LIBVA_DRIVER_NAME" = "radeonsi";
  };
 
  hardware.nvidia.prime = {
    offload.enable = true;
    nvidiaBusId = "1@0:0:0";
    amdgpuBusId = "5@0:0:0";
  };

  services.xserver = {
    enable = true;
    # Note: Adding the amdgpu driver here will cause xorg to crash.
    videoDrivers = [ "nvidia" ];
  };
}
```

- I've used the `nvidia-offload` script with the Brave and qutebrowser while rending WebGL content. I confirmed the dGPU was being used with `nvidia-smi`.
- I've used the `nvidia-offload` script with VLC to get hardware-accelerated rending (via OpenGL). I don't think hardware-accelerated video decoding is working.
- I've used hardware-accelerated video encoding with openshot, using nvencode.
- Running `xrandr --setprovideroutputsource [NVIDIA dGPU] [AMD iGPU]` enables the HDMI port on the dGPU. But I have yet to successfully use an HDMI display.

I'm summary, I'd like for this to be merged ;)
