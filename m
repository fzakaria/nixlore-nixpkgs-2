From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System can not shut down with Plasma on Wayland
Date: Mon, 24 Apr 2023 22:47:43 +0000
Message-ID: <228045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228045
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My system cannot shutdown when running Plasma via a Wayland session. When shutting down or rebooting, it will instead infinitely wait for "A stop job is running for X11 Server" with no time limit. This does not occur when running plasma in an X11 session

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start a Plasma session via Wayland
2. `sudo reboot` or shut down via graphical menu
3. Infinite hang of display-manager.service on shutdown

### Expected behavior
The system shut down correctly, no matter if I am running via Wayland or X11.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I'm running on relatively new hardware with a Ryzen 9 7900X as the primary GPU and an RX 7900 XTX via DRI_PRIME offloading on the modesetting drivers. Relevant parts:

```nix
  boot = {
    kernelPackages = pkgs.linuxKernel.packages.linux_6_2;
    kernelParams = [
      "amdgpu.sg_display=0"
      "amd_iommu=on"
      "iommu=pt"
    ];
  };

  services = {
    xserver.videoDrivers = [ "modesetting" "fbdev" ];
    #xserver.videoDrivers = [ "amdgpu" ];
  };

  hardware = {
    enableRedistributableFirmware = true;
    opengl = {
      driSupport = true;
      driSupport32Bit = true;
      extraPackages = with pkgs; [
        amdvlk
        rocm-opencl-icd
        rocm-opencl-runtime
      ];
      extraPackages32 = with pkgs; [
        driversi686Linux.amdvlk
      ];
    };
  };
```

### Notify maintainers

@abbradar @ttuegel 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.12, NixOS, 23.05 (Stoat), 23.05.20230423.e78d25d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228045
