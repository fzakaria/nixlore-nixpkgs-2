From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xanmod: Ashmem not found
Date: Thu, 09 Jun 2022 09:55:43 +0000
Message-ID: <177011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177011
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The xanmod [website](https://xanmod.org/) says that Ashmem is included by default, but it doesn't seem to be the case.

### Steps To Reproduce
Steps to reproduce the behavior:
```
- modprobe ashmem_linux
modprobe: FATAL: Module ashmem_linux not found in directory /run/booted-system/kernel-modules/lib/modules/5.18.1-xanmod1
```
Also trying to start waydroid-container service:
```
Jun 09 11:45:21 nixos-wlaptop systemd[1]: Started Waydroid Container.
Jun 09 11:45:21 nixos-wlaptop waydroid[21215]: [11:45:21] Failed to load ashmem driver
Jun 09 11:45:21 nixos-wlaptop waydroid[21215]: [11:45:21] modprobe: FATAL: Module ashmem_linux not found in directory /run/booted-system/kernel-modules/lib/modules/5.18.1-xanmod1
Jun 09 11:45:21 nixos-wlaptop waydroid[21215]: [11:45:21] Failed to load Ashmem driver
```
### Notify maintainers
 @fortuneteller2k @lovesegfault @Atemu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.1-xanmod1, NixOS, 22.11 (Raccoon), 22.11pre383837.033bd4fa9a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0`
 - channels(root): `"home-manager, nixos"`
 - channels(quantmint): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177011
