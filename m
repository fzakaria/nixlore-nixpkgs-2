From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suspended system wakes up immediately
Date: Mon, 24 Apr 2023 22:52:53 +0000
Message-ID: <228046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228046
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When suspending the my system, it wakes up immediately after only a few seconds.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `systemctl suspend` or via graphical interface in Plasma
2. Immediate wake up from suspend

### Expected behavior
Suspend to RAM should work without unexpected wakeup.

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
This may be related to https://wiki.archlinux.org/title/Power_management/Suspend_and_hibernate#Instantaneous_wakeups_from_suspend (Kernel 6.2 and a new Ryzen 9 7900X) but the workaround from the Arch wiki does not apply on my system (there is no i2c device with `wakeup`).

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/228046
