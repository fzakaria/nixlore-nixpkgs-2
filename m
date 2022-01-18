From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: During nixos-rebuild switch --upgrade: proc-sys-fs-binfmt_misc.mount is not active, cannot reload
Date: Tue, 18 Jan 2022 15:03:28 +0000
Message-ID: <155485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155485
X-GitHub-Login: kaldonir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When a system's configuration includes `boot.binfmt.emulatedSystems`,  during `nixos-rebuild switch --upgrade`, I sometimes encounter the error message `proc-sys-fs-binfmt_misc.mount is not active, cannot reload`. This seems to be benign, because the system still behaves as expected after the switch. Running `nixos-rebuild switch --upgrade` again doesn't encounter this error again and simply succeeds.

In particular, the affected systems contain these settings:
```
  boot.binfmt.emulatedSystems = [ "aarch64-linux" "armv7l-linux" ];
```

### Steps To Reproduce

I'm not sure how to reproduce it. This sometimes happens overnight in the `nixos-upgrade` systemd service, so I suppose some package update can trigger this.

### Expected behavior
I'm simply running `nixos-rebuild switch --upgrade` on a stable channel, so I don't expect this to cause errors like this. 

### Additional context

Example logs of such a failing system activation in `nixos-upgrade`:

```
Jan 17 04:41:05 my-host nixos[57842]: switching to system configuration /nix/store/kj7g6gw08hhrwc2ahhynsj1cyvmaw7q5-nixos-system-my-host-21.11.335288.3ddd960a3b5
Jan 17 04:41:05 my-host nixos-upgrade-start[57842]: stopping the following units: audit.service, chronyd.service, cpufreq.service, dehydrated.timer, dehydratedNginxReload.timer, dnsmasq.service, fstrim.timer, haveged.service, kmod-static-nodes.service, mount-pstore.service, network-local-commands.service, network-setup.service, nix-gc.timer, nix-optimise.timer, nixos-upgrade.timer, nscd.service, proc-sys-fs-binfmt_misc.automount, prometheus-node-exporter.service, resolvconf.service, systemd-binfmt.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, systemd-vconsole-setup.service
Jan 17 04:41:05 my-host nixos-upgrade-start[57842]: NOT restarting the following changed units: getty@tty1.service, nixos-upgrade.service, systemd-fsck@dev-disk-by\x2duuid-9F31\x2d596F.service, systemd-journal-flush.service, systemd-logind.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-tmpfiles-setup.service, systemd-update-utmp.service, systemd-user-sessions.service
Jan 17 04:41:05 my-host nixos-upgrade-start[57842]: activating the configuration...
Jan 17 04:41:05 my-host nixos-upgrade-start[57917]: setting up /etc...
Jan 17 04:41:06 my-host nixos-upgrade-start[57842]: restarting systemd...
Jan 17 04:41:06 my-host nixos-upgrade-start[57842]: setting up tmpfiles
Jan 17 04:41:06 my-host nixos-upgrade-start[57842]: reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, firewall.service, proc-sys-fs-binfmt_misc.mount, reload-systemd-vconsole-setup.service, sys-fs-fuse-connections.mount, sys-kernel-config.mount, sys-kernel-debug.mount
Jan 17 04:41:06 my-host nixos-upgrade-start[58097]: proc-sys-fs-binfmt_misc.mount is not active, cannot reload.
Jan 17 04:41:06 my-host nixos-upgrade-start[57842]: restarting the following units: network-addresses-enp4s0.service, nginx.service, sshd.service, systemd-journald.service
Jan 17 04:41:06 my-host nixos-upgrade-start[57842]: starting the following units: audit.service, chronyd.service, cpufreq.service, dehydrated.timer, dehydratedNginxReload.timer, dnsmasq.service, fstrim.timer, haveged.service, kmod-static-nodes.service, mount-pstore.service, network-local-commands.service, network-setup.service, nix-gc.timer, nix-optimise.timer, nixos-upgrade.timer, nscd.service, proc-sys-fs-binfmt_misc.automount, prometheus-node-exporter.service, resolvconf.service, systemd-binfmt.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-vconsole-setup.service
Jan 17 04:41:07 my-host nixos-upgrade-start[57842]: the following new units were started: systemd-tmpfiles-clean.service
Jan 17 04:41:07 my-host nixos[57842]: switching to system configuration /nix/store/kj7g6gw08hhrwc2ahhynsj1cyvmaw7q5-nixos-system-my-host-21.11.335288.3ddd960a3b5 failed (status 4)
Jan 17 04:41:07 my-host nixos-upgrade-start[51748]: warning: error(s) occurred while switching to the new configuration
Jan 17 04:41:07 my-host systemd[1]: nixos-upgrade.service: Main process exited, code=exited, status=1/FAILURE
Jan 17 04:41:07 my-host systemd[1]: nixos-upgrade.service: Failed with result 'exit-code'.
Jan 17 04:41:07 my-host systemd[1]: Failed to start NixOS Upgrade.
Jan 17 04:41:07 my-host systemd[1]: nixos-upgrade.service: Consumed 2min 5.638s CPU time, received 400.9M IP traffic, sent 1.3M IP traffic.
Jan 18 04:40:12 my-host systemd[1]: Starting NixOS Upgrade...
Jan 18 04:40:13 my-host nixos-upgrade-start[59021]: building Nix...
Jan 18 04:40:14 my-host nixos-upgrade-start[59021]: building the system configuration...
Jan 18 04:40:19 my-host nixos[59158]: switching to system configuration /nix/store/kj7g6gw08hhrwc2ahhynsj1cyvmaw7q5-nixos-system-my-host-21.11.335288.3ddd960a3b5
Jan 18 04:40:19 my-host nixos-upgrade-start[59158]: activating the configuration...
Jan 18 04:40:19 my-host nixos-upgrade-start[59214]: setting up /etc...
Jan 18 04:40:20 my-host nixos-upgrade-start[59158]: setting up tmpfiles
Jan 18 04:40:20 my-host nixos[59158]: finished switching to system configuration /nix/store/kj7g6gw08hhrwc2ahhynsj1cyvmaw7q5-nixos-system-my-host-21.11.335288.3ddd960a3b5
Jan 18 04:40:20 my-host systemd[1]: nixos-upgrade.service: Deactivated successfully.
Jan 18 04:40:20 my-host systemd[1]: Finished NixOS Upgrade.
Jan 18 04:40:20 my-host systemd[1]: nixos-upgrade.service: Consumed 7.802s CPU time, received 16.6K IP traffic, sent 7.3K IP traffic.
```

As far as I understand it, 

1. `nixos-rebuild switch` first stops the `proc-sys-fs-binfmt_misc.automount` and `systemd-binfmt.service` units, and
2.  then tries to reload `proc-sys-fs-binfmt_misc.mount`. 

The first step might affect the second one and cause it to fail, but I don't understand enough about systemd to be sure.

### Notify maintainers

The module doesn't contain explicit maintainer meta data, but @matthewbauer has touched a lot of lines in this module, and @flokli was involved in some change to the way the systemd units are handled: https://github.com/NixOS/nixpkgs/commit/4e2715934e2c995554c5d70fe4eea12716425480

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.87, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-19.09.2229.d7843c8add6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155485
