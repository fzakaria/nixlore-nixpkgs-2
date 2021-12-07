From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd: 249.5 -> 249.7 & various fixes
Date: Tue, 07 Dec 2021 12:42:03 +0000
Message-ID: <149153.c987890323@nixpkgs.nixlore.dev>
In-Reply-To: <149153@nixpkgs.nixlore.dev>
References: <149153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149153#issuecomment-987890323
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this upgrade the running init process when running rebuild switch?

```
+ ssh -p62954 yaya.yuka.dev 'sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch'
updating GRUB 2 menu...
removing obsolete file /boot/kernels/nranbvnqg5ijmjrnvj6g5fg2w90ia3ha-initrd-linux-5.15.4-initrd
removing obsolete file /boot/kernels/shl48yrwmdxnndrmim11ylbvpsfzjjc3-linux-5.15.4-bzImage
stopping the following units: acme-fixperms.service, audit.service, bind.service, coturn.service, deluged.service, dhparams-init.service, docker.service, docker.socket, dovecot2.service, gitea-port-forward.service, gitea.service, gotify-server.service, hedgedoc.service, heisenbridge.service, iperf3.service, jellyfin.service, jicofo.service, jitsi-videobridge2.service, kmod-static-nodes.service, matrix-synapse.service, mautrix-telegram.service, mount-pstore.service, network-local-commands.service, nix-daemon.service, nix-daemon.socket, nscd.service, opendkim.service, pleroma.service, postfix.service, postgresql.service, proc-sys-fs-binfmt_misc.automount, prometheus-jitsi-exporter.service, prometheus-nginx-exporter.service, prometheus-node-exporter.service, prosody.service, radicale.service, redis.service, restic-rest-server.service, rspamd.service, systemd-binfmt.service, systemd-modules-load.service, systemd-networkd-wait-online.service, systemd-networkd.service, systemd-networkd.socket, systemd-resolved.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, trainsearch.service, up-rewrite-proxy.service, vnstat.service, zram-reloader.service
NOT restarting the following changed units: getty@tty1.service, systemd-fsck@dev-disk-by\x2duuid-95271c9f\x2dcd5a\x2d4c29\x2da2c8\x2da7b22ac95184.service, systemd-fsck@dev-disk-by\x2duuid-9a4eac20\x2d0c82\x2d4793\x2d9537\x2d4970273d7204.service, systemd-journal-flush.service, systemd-logind.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-tmpfiles-setup.service, systemd-update-utmp.service, systemd-user-sessions.service, user-runtime-dir@1000.service, user@1000.service, zram-init-zram0.service
activating the configuration...
setting up secrets...
setting up /etc...
setting up secrets...
restarting systemd...
reloading user units for yuka...
setting up tmpfiles
reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, gitlab-runner.service, nftables.service, proc-sys-fs-binfmt_misc.mount, reload-systemd-vconsole-setup.service, sys-fs-fuse-connections.mount, sys-kernel-config.mount, sys-kernel-debug.mount
gitlab-runner.service is not active, cannot reload.
proc-sys-fs-binfmt_misc.mount is not active, cannot reload.
restarting the following units: home-manager-yuka.service, nginx.service, sshd.service, systemd-journald.service
starting the following units: acme-fixperms.service, audit.service, bind.service, coturn.service, deluged.service, dhparams-init.service, docker.socket, dovecot2.service, gitea-port-forward.service, gitea.service, gotify-server.service, hedgedoc.service, heisenbridge.service, iperf3.service, jellyfin.service, jicofo.service, jitsi-videobridge2.service, kmod-static-nodes.service, matrix-synapse.service, mautrix-telegram.service, mount-pstore.service, network-local-commands.service, nix-daemon.socket, nscd.service, opendkim.service, pleroma.service, postfix.service, postgresql.service, proc-sys-fs-binfmt_misc.automount, prometheus-jitsi-exporter.service, prometheus-nginx-exporter.service, prometheus-node-exporter.service, prosody.service, radicale.service, redis.service, restic-rest-server.service, rspamd.service, systemd-binfmt.service, systemd-modules-load.service, systemd-networkd-wait-online.service, systemd-networkd.socket, systemd-resolved.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, trainsearch.service, up-rewrite-proxy.service, vnstat.service, zram-reloader.service
the following new units were started: systemd-vconsole-setup.service
```
