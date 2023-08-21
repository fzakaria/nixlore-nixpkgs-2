From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clipboard sync broken with both `xpra` and `xrdp`
Date: Mon, 21 Aug 2023 11:59:10 +0000
Message-ID: <250533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250533
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can not make clipboard sync work with neither `xpra` nor `xrdp`. Copy pasting does not work in any direction.

### Steps To Reproduce

```nix
{ config, pkgs, lib, modulesPath, ... }: {
  # for nixos-rebuild build-vm
  imports = [ (modulesPath + "/virtualisation/qemu-vm.nix") ];
  virtualisation =
    {
      forwardPorts = [
        { from = "host"; host.port = 3389; guest.port = 3389; }
        { from = "host"; host.port = 10000; guest.port = 10000; }
      ];
      cores = 4;
      memorySize = 1024;
      graphics = false;
    };

  # global stuff
  system.stateVersion = "23.05";

  # xrdp specifics
  services.xrdp = {
    enable = true;
    openFirewall = true;
    defaultWindowManager = "xfce4-session";
  };

  services.xserver = {
    enable = true;
    desktopManager.xfce.enable = true;
    exportConfiguration = true;
    autorun = false;
    displayManager.xpra.enable = true;
  };
  # ...
}
```

### Expected behavior
Clipboard sync should work?

### Additional context
Maybe this is an issue in some common part of both xpra and xrdp, i.e. a bug in Xorg itself?

### Notify maintainers

@offline @numinit @mvnetbiz @chvp

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.05 (Stoat), 23.05.20230808.7828754`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - channels(wucke13): `"nixpkgs-unstable-19.09pre170896.6e5caa3f8ac, nixos-unstable-small-19.03pre161392.50bb0afa7ce, nixos-unstable-21.03pre246062.420f89ceb26"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250533
