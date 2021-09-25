From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rollback downloads new packages
Date: Sat, 25 Sep 2021 13:31:20 +0000
Message-ID: <139437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139437
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nixos-rebuild switch --rollback` downloads new packages. why is that the case? it would be good if you can rollback without internet.
```
[root@gaming:~]# nixos-rebuild switch --rollback
these derivations will be built:
  /nix/store/nf89mggq1434092bvamnzim99mc9bs9k-nixos-rebuild.drv
these paths will be fetched (0.28 MiB download, 1.05 MiB unpacked):
  /nix/store/bdi9g1cs5zarh2zjc3qfr123jbyd4la6-jq-1.6-lib
  /nix/store/nzsa51ydpiswbff70bczkb3hp87w0sjm-jq-1.6-bin
  /nix/store/zhbdvvj4k4wrazk1bdl1dzz2n5fngxq1-onig-6.9.6
copying path '/nix/store/zhbdvvj4k4wrazk1bdl1dzz2n5fngxq1-onig-6.9.6' from 'https://cache.nixos.org'...
copying path '/nix/store/bdi9g1cs5zarh2zjc3qfr123jbyd4la6-jq-1.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/nzsa51ydpiswbff70bczkb3hp87w0sjm-jq-1.6-bin' from 'https://cache.nixos.org'...
building '/nix/store/nf89mggq1434092bvamnzim99mc9bs9k-nixos-rebuild.drv'...
switching from generation 277 to 276
updating GRUB 2 menu...
stopping the following units: accounts-daemon.service, colord.service, docker.service, docker.socket, fwupd.service, nix-daemon.service, nix-daemon.socket, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, udisks2.service
Job for udisks2.service canceled.
NOT restarting the following changed units: display-manager.service, libvirt-guests.service
activating the configuration...
setting up /etc...
reloading user units for davidak...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: home-manager-davidak.service, polkit.service
starting the following units: accounts-daemon.service, colord.service, docker.socket, fwupd.service, nix-daemon.socket, systemd-udevd-control.socket, systemd-udevd-kernel.socket, udisks2.service
the following new units were started: systemd-ask-password-console.path
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nixos-rebuild switch --rollback
2. ???
3. copying path '...' from 'https://cache.nixos.org'...

### Expected behavior
rollback just rolls back to the previous version which is still on disk

### Additional context
system is built from locally checked out pull request, but i don't think that is relevant here

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.7, NixOS, 21.11 (Porcupine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"home-manager-21.05, nixos-21.05.1574.4181644d09b, nixos-hardware, nixos-unstable-21.11pre302615.967d40bec14"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139437
