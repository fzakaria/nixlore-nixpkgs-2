From: "kuwii" <kuwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BIOS interface looks strange when using QXL in QEMU/KVM
Date: Sat, 09 Jul 2022 10:32:24 +0000
Message-ID: <180838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180838
X-GitHub-Login: kuwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When set video device to QXL, the BIOS interface looks strange.

![Screenshot_20220709_182156](https://user-images.githubusercontent.com/10705175/178101650-83916663-e9a6-4b7e-a234-f0e4db28699c.png)

This bring troubles in some cases like unlocking Windows BitLocker because I can hardly see the input.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Related configurations:
    ```
    virtualisation.libvirtd.enable = true;
    virtualisation.libvirtd.qemu.swtpm.enable = true;
    virtualisation.libvirtd.qemu.ovmf.enable = true;
    virtualisation.libvirtd.qemu.ovmf.packages = [ pkgs.OVMFFull.fd ];
    services.spice-vdagentd.enable = true;

    environment.systemPackages = with pkgs; [
      virt-manager virt-viewer
      spice spice-gtk spice-protocol
      win-virtio win-spice
    ];
    ```
2. Create a virtual machine in `virt-manager`, with
    - Chipset: Q35
    - Video device: QXL
4. Power on the virtual machine.

### Expected behavior

Should normally show the interface.

### Screenshots

Shown in the description.

### Additional context

I hit this issue several months ago. And I can repro this on both of my 2 NixOS devices.

They are all using Nvidia driver. Not sure if it is related.

### Notify maintainers

Not sure which precisely the package is that causes the issue.

Ping maintainers of `qemu_kvm`
@edolstra @alyssais 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.52, NixOS, 22.11 (Raccoon), 22.11pre390544.b39924fc776`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos, nixtension"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180838
