From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No line numbers in error message
Date: Wed, 26 Oct 2022 17:15:27 +0000
Message-ID: <198248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198248
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

No line numbers in error message

**Steps To Reproduce**

1. Add

```
  # add boot option with kernel patch
  specialisation."amdgpu-patch-2223" = {
    inheritParentConfig = true;
    configuration = {
      boot.loader.grub.configurationName = "amdgpu-patch-2223";
      boot.kernelPackages = pkgs.linuxPackages_6_0;
      boot.kernelPatches = [
        { name = "amdgpu-patch";
          patch = builtins.fetchurl
                  "https://gitlab.freedesktop.org/drm/amd/uploads/9ed46172039be5ec2579699937c55ada/fail_suspend.patch";
        }
      ];
    };
  };
```

3. `nixos-rebuild switch`
4. See error

```
[root@gaming:~]# nixos-rebuild switch
building Nix...
building the system configuration...
trace: warning: The option `virtualisation.libvirtd.qemuPackage' defined in `/root/nixos/profiles/personal.nix' has been renamed to `virtualisation.libvirtd.qemu.package'.
trace: warning: The option `services.syncthing.declarative.folders' defined in `/root/nixos/users/davidak/base.nix' has been renamed to `services.syncthing.folders'.
trace: warning: The option `services.syncthing.declarative.devices' defined in `/root/nixos/users/davidak/base.nix' has been renamed to `services.syncthing.devices'.
trace: warning: The option `fonts.enableFontDir' defined in `/root/nixos/services/fonts' has been renamed to `fonts.fontDir.enable'.
trace: warning: services.restic.backups.nas.s3CredentialsFile is deprecated, please use services.restic.backups.nas.environmentFile instead.
error: The option `specialisation.amdgpu-patch-2223.configuration.boot.kernelPackages' is defined multiple times.

       Definition values:
       - In `/etc/nixos/configuration.nix'
       - In `/etc/nixos/configuration.nix'
(use '--show-trace' to show detailed location information)
```

**Expected behavior**

get line numbers

**`nix-env --version` output**

nix-env (Nix) 2.8.1

**Additional context**

cc @thufschmitt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198248
