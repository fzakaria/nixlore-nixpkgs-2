From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QEMU-KVM version 7.2.0 apprently breaks things with 4.1.0 (virt-manager) and 8.10.0 (virsh/libvirt)
Date: Mon, 19 Dec 2022 16:40:44 +0000
Message-ID: <206872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206872
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to create a vm or start a new one virt-manager throws an unexpected error

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use nix-flakes with the nixpkgs unstable import
2. Use these settings in you configuration.nix to enable virtulasation
```
{ config, pkgs, user, ... }:

{
  boot.extraModprobeConfig = ''
    options kvm_intel nested=1
  '';
  users.groups.libvirtd.members = [ "root" "${user}" ];
  virtualisation = {
    libvirtd = {
      enable = true;
      qemu = {
        verbatimConfig = ''
         nvram = [ "${pkgs.OVMF}/FV/OVMF.fd:${pkgs.OVMF}/FV/OVMF_VARS.fd" ]
        '';
      };
    };
    spiceUSBRedirection.enable = true;
  };
  environment = {
    systemPackages = with pkgs; [
      virt-manager
      qemu
      OVMF
    ];
  };
}
```
Yes dconf is enabled just in another module
3. Try creating a vm with virt-manager

### Expected behavior
A VM should be created

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Versions that are working together:
4.1.0 virt-manager
8.10.0 virsh
4.1.0 virt-install
qemu-x86_64 version 7.1.0 
Copyright (c) 2003-2022 Fabrice Bellard and the QEMU Project developers qemu-kvm
/run/current-system/sw/bin/libvirtd (libvirt) 8.10.0 libvirtd

Versions that are not working together:
4.1.0 virt-manager
8.10.0 virsh
4.1.0 virt-install
qemu-x86_64 version 7.2.0 
Copyright (c) 2003-2022 Fabrice Bellard and the QEMU Project developers qemu-kvm
/run/current-system/sw/bin/libvirtd (libvirt) 8.10.0 libvirtd

Rolling back to my older flake version works just fine, and the only thing obvious to me is the version diffrence.
Commands used to update the flake
```
cd ~/flake
nix flake update --commit-lock-file
sudo nixos-rebuild switch --flake .# --upgrade
```

flake.lock diff:
```
diff --git a/flake.lock b/flake.lock
index 93b6330..47aa72f 100644
--- a/flake.lock
+++ b/flake.lock
@@ -8,11 +8,11 @@
         "utils": "utils"
       },
       "locked": {
-        "lastModified": 1671209729,
-        "narHash": "sha256-zxn1eA/rMi2DOx43V7q87bGaDzvL7CMVY/Ti7lJ92DQ=",
+        "lastModified": 1671459164,
+        "narHash": "sha256-RbkDnvLV7WjbiF4Dpiezrf8kXxwieQXAVtY8ciRQj6Q=",
         "owner": "nix-community",
         "repo": "home-manager",
-        "rev": "7d55a72d4c1df694e87a41a7e6c9a7b6e9a40ca3",
+        "rev": "e7eba9cc46547ae86642ad3c6a9a4fb22c07bc26",
         "type": "github"
       },
       "original": {
@@ -23,11 +23,11 @@
     },
     "nixpkgs": {
       "locked": {
-        "lastModified": 1671200928,
-        "narHash": "sha256-mZfzDyzojwj6I0wyooIjGIn81WtGVnx6+avU5Wv+VKU=",
+        "lastModified": 1671359686,
+        "narHash": "sha256-3MpC6yZo+Xn9cPordGz2/ii6IJpP2n8LE8e/ebUXLrs=",
         "owner": "nixos",
         "repo": "nixpkgs",
-        "rev": "757b82211463dd5ba1475b6851d3731dfe14d377",
+        "rev": "04f574a1c0fde90b51bf68198e2297ca4e7cccf4",
         "type": "github"
       },
       "original": {
```

Virt-manager throws 2 error messages:
![2022-12-19_17-37](https://user-images.githubusercontent.com/80165193/208475264-1a0fd269-6ea9-4938-8d67-75239ec838e4.png)



### Notify maintainers
@edolstra 
@alyssais 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
Janik@nixos: nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/a2mfyh90szmc055ivfnv182b5a4naq90-nix-info
copying path '/nix/store/a2mfyh90szmc055ivfnv182b5a4naq90-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.83, NixOS, 23.05 (Stoat), 23.05.20221218.04f574a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206872
