From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: regression: tianocore/edk2 (ovmf uefi) update breaks qemu/kvm vm's
Date: Mon, 14 Mar 2022 02:22:57 +0000
Message-ID: <164064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164064
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Commit 9222b68380eb9195c7c87ca460fcb626d4e600ce broke my virt-manager vm's.  Every vm starts, but then immediately hangs at a black screen with 100% cpu usage on 1 core.  `htop` shows that thread split roughly 30/70 between kernel and virtualization.  I tried leaving the vm's running for a few hours but that made no difference.  I tried clearing the nvram folder, `/var/lib/libvirt/qemu/nvram/*` but that didn't help either.

9222b68380eb9195c7c87ca460fcb626d4e600ce updated the OVMF UEFI firmware my vm's were using, so I bisected the [edk2](https://github.com/tianocore/edk2) source and found the offending upstream [commit](https://github.com/tianocore/edk2/commit/b8675deaa819631db2667df63f89799fe65fc906).  It's something to do with TPM, and indeed I have software TPM enabled in my system config:
```xml
  <!-- virt-manager config -->
  <os>
    <type arch="x86_64" machine="pc-q35-5.0">hvm</type>
    <loader readonly="yes" type="rom">/run/libvirt/nix-ovmf/OVMF_CODE.fd</loader>
    <nvram>/var/lib/libvirt/qemu/nvram/ubuntu_VARS.fd</nvram>
  </os>
```
```nix
{
  virtualisation.libvirtd = {
    enable = true;
    onBoot = "ignore";
    onShutdown = "shutdown";

    qemu = {
      ovmf = {
        enable = true;
        package = pkgs.OVMFFull; # (1)
      };
      runAsRoot = false;
      swtpm.enable = true; # (2)
    };
  };
}
```
I tried removing line 2 but that didn't change anything (the particular ubuntu vm I'm trying to boot isn't even using tpm).  I also tried removing line 1 to force the system to use the `pkgs.OVMF` default, but that started throwing `qemu: could not load PC BIOS '/run/libvirt/nix-ovmf/OVMF_CODE.fd'` errors even though that file exists.  I'm not sure what else I can try short of recreating the vm's from scratch.

### Expected behavior
VM boots into "tianocore" uefi logo, then proceeds to boot as normal.

### Additional context
Ryzen 3950x
Asrock X570 Taichi

### Notify maintainers
@alyssais

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.28, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164064
