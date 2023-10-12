From: "marrobHD" <marrobHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxc-container: Why is "LoadCredential=" overwritten
Date: Thu, 12 Oct 2023 11:55:16 +0000
Message-ID: <260670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260670
X-GitHub-Login: marrobHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The systemd drop-in `systemd-lxc-service-overrides` in [lxc-container.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/lxc-container.nix)  overrides `LoadCredential`(`LoadCredential=` is set). Why is it necessary to overwrite LoadCredential?
```nix
    # Add the overrides from lxd distrobuilder
    # https://github.com/lxc/distrobuilder/blob/05978d0d5a72718154f1525c7d043e090ba7c3e0/distrobuilder/main.go#L630
    systemd.packages = [
      (pkgs.writeTextFile {
        name = "systemd-lxc-service-overrides";
        destination = "/etc/systemd/system/service.d/zzz-lxc-service.conf";
        text = ''
          [Service]
          ProcSubset=all
          ProtectProc=default
          ProtectControlGroups=no
          ProtectKernelTunables=no
          NoNewPrivileges=no
          LoadCredential=
        '' + lib.optionalString cfg.privilegedContainer ''
          # Additional settings for privileged containers
          ProtectHome=no
          ProtectSystem=no
          PrivateDevices=no
          PrivateTmp=no
          ProtectKernelLogs=no
          ProtectKernelModules=no
          ReadWritePaths=
        '';
      })
    ];
```
I use `LoadCredential` in my systemd units and allowing it in an lxc has not caused any issues on my side so far.

Previously I copied the overrides from [lxc-container.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/lxc-container.nix) and commented it out, and it got overwritten. That does not work anymore...
As far as I know, it merges based on priority (and both would be default), but that shouldn't cause disabling LoadCredential upstream anyway.

I tried to overwrite with `(lib.hiPrio (pkgs.writeTextFile ...` but that was not successful.
What can I do to fix my system?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Attach the following config & build:
lxc-container.nix
```nix
{ modulesPath, pkgs, lib, config, ... }:
{
  imports = [
   (modulesPath + "/virtualisation/lxc-container.nix")
  ];

    # override  bc it breaks step-ca
    systemd.packages = [
      (lib.hiPrio (pkgs.writeTextFile {
        name = "systemd-lxc-service-overrides";
        destination = "/etc/systemd/system/service.d/zzz-lxc-service.conf";
        text = ''
          [Service]
          ProcSubset=all
          ProtectProc=default
          ProtectControlGroups=no
          ProtectKernelTunables=no
          NoNewPrivileges=no
          # LoadCredential=   
        '' + lib.optionalString config.virtualisation.lxc.privilegedContainer ''
          # Additional settings for privileged containers
          ProtectHome=no
          ProtectSystem=no
          PrivateDevices=no
          PrivateTmp=no
          ProtectKernelLogs=no
          ProtectKernelModules=no
          ReadWritePaths=
        '';
      }))
    ];
}
```
3. View `/etc/systemd/system/service.d/zzz-lxc-service.conf` and see that `LoadCredential=` is not commented out.

### Expected behavior
`LoadCredential=` should be commented out.

### Notify maintainers
@adamcstephens

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.16-10-pve, NixOS, 23.11 (Tapir), 23.11.20231009.f99e5f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-23.11pre523424.f718d9b5d27a"`
 - nixpkgs: `/nix/store/902j4afzd3glcviwv1kzkqq3bb05y736-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260670
