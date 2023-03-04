From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles: optimize base and minimal profiles
Date: Sat, 04 Mar 2023 11:17:55 +0000
Message-ID: <219354.c1454704741@nixpkgs.nixlore.dev>
In-Reply-To: <219354@nixpkgs.nixlore.dev>
References: <219354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219354#issuecomment-1454704741
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before PR:
```
838ms systemd-modules-load.service
642ms dev-loop0.device
477ms user@1737.service
385ms dbus.service
273ms resolvconf.service
246ms systemd-tmpfiles-setup-dev.service
234ms systemd-oomd.service
229ms systemd-udevd.service
208ms zfs-mount.service
184ms mount-pstore.service
177ms systemd-logind.service
161ms systemd-udev-trigger.service
132ms sshd@0-192.168...-192.168....service
121ms systemd-timesyncd.service
107ms systemd-journald.service
102ms network-setup.service
100ms network-addresses-enp1s0.service
 91ms dev-hugepages.mount
 91ms modprobe@drm.service
 90ms dev-mqueue.mount
 88ms audit.service
 73ms systemd-remount-fs.service
 64ms sys-fs-fuse-connections.mount
 63ms sys-kernel-config.mount
 47ms systemd-journal-catalog-update.service
 46ms systemd-journal-flush.service
 44ms modprobe@efi_pstore.service
 36ms systemd-random-seed.service
 30ms systemd-update-utmp.service
 29ms user-runtime-dir@1737.service
 28ms systemd-tmpfiles-setup.service
 27ms systemd-user-sessions.service
 20ms kmod-static-nodes.service
 19ms modprobe@configfs.service
 16ms systemd-sysctl.service
 15ms modprobe@fuse.service
 15ms network-local-commands.service
 13ms nscd.service
  8ms zfs-share.service
  7ms systemd-update-done.service
```

After PR:
```
873ms systemd-modules-load.service
711ms dev-loop0.device
424ms user@1737.service
316ms systemd-udevd.service
289ms dbus.service
258ms systemd-oomd.service
239ms resolvconf.service
208ms systemd-tmpfiles-setup-dev.service
180ms zfs-mount.service
158ms mount-pstore.service
148ms systemd-timesyncd.service
140ms systemd-udev-trigger.service
134ms systemd-journald.service
133ms sshd@0-192.168....-192.168.....service
110ms systemd-logind.service
105ms network-setup.service
105ms network-addresses-enp1s0.service
 87ms dev-hugepages.mount
 87ms modprobe@drm.service
 86ms audit.service
 86ms dev-mqueue.mount
 68ms systemd-remount-fs.service
 58ms sys-fs-fuse-connections.mount
 56ms sys-kernel-config.mount
 49ms systemd-random-seed.service
 45ms systemd-journal-flush.service
 43ms systemd-journal-catalog-update.service
 38ms systemd-tmpfiles-setup.service
 31ms network-local-commands.service
 29ms systemd-update-utmp.service
 28ms user-runtime-dir@1737.service
 26ms systemd-user-sessions.service
 19ms kmod-static-nodes.service
 19ms modprobe@configfs.service
 19ms systemd-sysctl.service
 16ms modprobe@fuse.service
 16ms modprobe@efi_pstore.service
 10ms zfs-share.service
  7ms nscd.service
  7ms systemd-update-done.service
```

Data collected on a test virtual machine.
