From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.3 -> 253.5
Date: Fri, 02 Jun 2023 17:39:07 +0000
Message-ID: <229610.c1574090278@nixpkgs.nixlore.dev>
In-Reply-To: <229610@nixpkgs.nixlore.dev>
References: <229610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229610#issuecomment-1574090278
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update worked for me with this branch. Issue seems fixed:

```
[arian@utm:/mnt/Projects/nixos-stuff]$ sudo nixos-rebuild switch --flake .
[sudo] password for arian: 
warning: Git tree '/mnt/Projects/nixos-stuff' is dirty
building the system configuration...
warning: Git tree '/mnt/Projects/nixos-stuff' is dirty
updating systemd-boot from 253.3 to 253.4
Copied "/nix/store/279id6a3h71a9b1whjzi2qcd9r680vrh-systemd-253.4/lib/systemd/boot/efi/systemd-bootaa64.efi" to "/boot/EFI/systemd/systemd-bootaa64.efi".
Copied "/nix/store/279id6a3h71a9b1whjzi2qcd9r680vrh-systemd-253.4/lib/systemd/boot/efi/systemd-bootaa64.efi" to "/boot/EFI/BOOT/BOOTAA64.EFI".
stopping the following units: audit.service, kmod-static-nodes.service, logrotate-checkconf.service, mount-pstore.service, network-local-commands.service, nscd.service, openvscode-server.service, systemd-binfmt.service, systemd-modules-load.service, systemd-networkd-wait-online.service, systemd-networkd.service, systemd-networkd.socket, systemd-oomd.service, systemd-oomd.socket, systemd-resolved.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service
NOT restarting the following changed units: getty@tty1.service, systemd-fsck@dev-disk-by\x2dpartlabel-esp.service, systemd-journal-flush.service, systemd-logind.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-update-utmp.service, systemd-user-sessions.service, user-runtime-dir@1000.service, user@1000.service
activating the configuration...
setting up /etc...
restarting systemd...
reloading user units for arian...
setting up tmpfiles
reloading the following units: dbus.service, reload-systemd-vconsole-setup.service
restarting the following units: nix-daemon.service, sshd.service, systemd-journald.service
starting the following units: audit.service, kmod-static-nodes.service, logrotate-checkconf.service, mount-pstore.service, network-local-commands.service, nscd.service, systemd-binfmt.service, systemd-modules-load.service, systemd-networkd-wait-online.service, systemd-networkd.socket, systemd-oomd.socket, systemd-resolved.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket

```
