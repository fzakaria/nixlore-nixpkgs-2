From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-based initrd: missing kernel modules for fs with type "auto"
Date: Sat, 08 Apr 2023 23:49:16 +0000
Message-ID: <225352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225352
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Kernel modules needed to mount filesystems with type "auto" can be missing in systemd-based initrd.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Declare a filesystem with `fsType = "auto"` and `neededForBoot = true`.
   This combination is probably quite common: for instance, a simple declaration like `fileSystems."/".label = "nixos";` verifies both, as the fsType option is ["auto" by default](https://github.com/NixOS/nixpkgs/blob/e8a861f940da69ca8d4607b893354b7177f7250e/nixos/modules/tasks/filesystems.nix#L47), and the root filesystem "/" is [always considered needed for boot](https://github.com/NixOS/nixpkgs/blob/e8a861f940da69ca8d4607b893354b7177f7250e/nixos/lib/utils.nix#L13-L14).

2. Enable systemd in initrd: `boot.initrd.systemd.enable = true;`
3. Build the system and try booting.

### Expected behavior
The initrd mounts the root filesystem and the system boots successfully.

### Additional context

Each module under [nixos/modules/tasks/filesystems/](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/tasks/filesystems) adds appropriate kernel modules to `boot.initrd.availableKernelModules` or `boot.initrd.kernelModules` based on the fsType's of all declared filesystems ([available as `boot.initrd.supportedFilesystems`](https://github.com/NixOS/nixpkgs/blob/e8a861f940da69ca8d4607b893354b7177f7250e/nixos/modules/system/boot/stage-1.nix#L731)).

For instance, here is an extract from the module in charge of the ext series of filesystems: https://github.com/NixOS/nixpkgs/blob/e8a861f940da69ca8d4607b893354b7177f7250e/nixos/modules/tasks/filesystems/ext.nix#L5 https://github.com/NixOS/nixpkgs/blob/e8a861f940da69ca8d4607b893354b7177f7250e/nixos/modules/tasks/filesystems/ext.nix#L16

This means however that the kernel modules needed to mount filesystems with type "auto" will be missing, as we can't know their real type in advance, and thus which kernel modules are needed to mount them.

A possible solution would be to make a predefined list of kernel modules available in the initrd if any filesystem is of type "auto".

### Notify maintainers
@ElvishJerricco
@dasJ

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.9-zen1, NixOS, 23.05 (Stoat), 23.05.20230408.6f95dd4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/store/pmyn8x8ilqpbg73c6d3qn8k39djn224c-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225352
