From: "adryd325" <adryd325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "sys-kernel-debug.mount" fails when running `nixos-rebuild switch` in a Proxmox LXC
Date: Wed, 02 Feb 2022 23:45:34 +0000
Message-ID: <157918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157918
X-GitHub-Login: adryd325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
"sys-kernel-debug.mount" fails when running `nixos-rebuild switch` in a Proxmox LXC

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a Proxmox LXC using this guide https://nixos.wiki/wiki/Proxmox_Linux_Container
2. run nixos-rebuild switch after logging in as root

### Expected behavior
No error about sys-kernel-debug.mount should be thrown
it should be potentially disabled in containers since that stopped it from throwing the error

### Screenshots
```console
[root@nixos:~]# nixos-rebuild switch
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for root...
setting up tmpfiles
warning: the following units failed: sys-kernel-debug.mount

× sys-kernel-debug.mount - Kernel Debug File System
     Loaded: loaded (/etc/systemd/system/sys-kernel-debug.mount; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Wed 2022-02-02 23:44:55 UTC; 14ms ago
      Where: /sys/kernel/debug
       What: debugfs
       Docs: https://www.kernel.org/doc/Documentation/filesystems/debugfs.txt
             https://www.freedesktop.org/wiki/Software/systemd/APIFileSystems
         IP: 0B in, 0B out
        CPU: 1ms

Feb 02 23:44:55 nixos systemd[1]: Mounting Kernel Debug File System...
Feb 02 23:44:55 nixos mount[2363]: mount: /sys/kernel/debug: permission denied.
Feb 02 23:44:55 nixos systemd[1]: sys-kernel-debug.mount: Mount process exited, code=exited, status=32/n/a
Feb 02 23:44:55 nixos systemd[1]: sys-kernel-debug.mount: Failed with result 'exit-code'.
Feb 02 23:44:55 nixos systemd[1]: Failed to mount Kernel Debug File System.
warning: error(s) occurred while switching to the new configuration
```

### Additional context
I used this build from hydra
https://hydra.nixos.org/build/166309459

### Notify maintainers
@mkg20001

### Metadata
```console
[root@nixos:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.22-5-pve, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335733.f6ddd55d5f9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157918
