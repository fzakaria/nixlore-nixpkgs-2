From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sway does not start with Vulkan renderer on AMD GPU
Date: Sun, 30 Apr 2023 11:38:27 +0000
Message-ID: <229108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229108
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After following instructions from https://nixos.wiki/wiki/Sway, the Sway DE starts just as expected. However, when you attempt to start it with `WLR_RENDERER=vulkan` it fails due to:
```console
$ WLR_RENDERER=vulkan sway
00:00:00.027 [wlr] [render/vulkan/vulkan.c:185] Could not create instance: ERROR_LAYER_NOT_PRESENT (-6)
00:00:00.027 [wlr] [render/vulkan/renderer.c:1794] creating vulkan instance for renderer failed
00:00:00.027 [wlr] [render/wlr_renderer.c:271] Failed to create a Vulkan renderer
00:00:00.027 [wlr] [render/wlr_renderer.c:333] Could not initialize renderer
00:00:00.027 [sway/server.c:79] Failed to create renderer
```

This is with amdgpu/mesa driver on a AMD RX 6800 XT. `amdvlk` is not installed since this prevents Halo Infinite from launching:

```nix
# https://wiki.archlinux.org/title/AMDGPU
{ config, pkgs, lib, ... }: {
  boot.initrd.kernelModules = [ "amdgpu" ]; # Fonts fix
  services.xserver.videoDrivers = [ "amdgpu" ]; # Wayland

  hardware.opengl = {
    # Mesa
    enable = true;

    # Vulkan
    driSupport = true;
    driSupport32Bit = true; # Steam support
  
    extraPackages = with pkgs; [
      # Vulkan
      #amdvlk # Outdated
      
      # HIP
      #rocm-opencl-icd
      #rocm-opencl-runtime

      # VAAPI
      vaapiVdpau
      libvdpau-va-gl
    ];
  };
  
  # HIP
  #systemd.tmpfiles.rules = [
  #	"L+    /opt/rocm/hip   -    -    -     -    ${pkgs.hip}"
  #];
}

```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Follow: https://nixos.wiki/wiki/Sway,
2. Run: `$ WLR_RENDERER=vulkan sway`

### Expected behavior
I was able to use `WLR_RENDERER=vulkan` with my previous NVIDIA GPU.

### Notify maintainers

@primeos
@Synthetica9

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.13, NixOS, 23.05 (Stoat), 23.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229108
