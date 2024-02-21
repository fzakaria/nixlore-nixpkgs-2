From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/initrd: follow init param symlinks
Date: Wed, 21 Feb 2024 17:01:54 +0000
Message-ID: <209964.r1893852742@nixpkgs.nixlore.dev>
In-Reply-To: <209964@nixpkgs.nixlore.dev>
References: <209964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209964#pullrequestreview-1893852742
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ journalctl -b -u initrd-nixos-activation
Feb 21 08:16:34 localhost systemd[1]: initrd-nixos-activation.service: starting held back, waiting for: initrd-fs.target
Feb 21 08:16:37 localhost systemd[1]: initrd-nixos-activation.service: Reinstalled deserialized job initrd-nixos-activation.service/start as 33
Feb 21 08:16:37 localhost systemd[1]: initrd-nixos-activation.service: starting held back, waiting for: initrd-fs.target
Feb 21 08:16:37 localhost systemd[1]: initrd-nixos-activation.service: AssertPathExists=/etc/initrd-release succeeded.
Feb 21 08:16:37 localhost systemd[1]: initrd-nixos-activation.service: Will spawn child (service_enter_start): /nix/store/ck5cf7fg48r7jh1w8fxgri5kqs5gy1hn-unit-script-initrd-nixos-activation-start/bin/initrd-nixos-activation-start
Feb 21 08:16:37 localhost systemd[1]: initrd-nixos-activation.service: Passing 0 fds to service
Feb 21 08:16:37 localhost systemd[1]: initrd-nixos-activation.service: About to execute: /nix/store/ck5cf7fg48r7jh1w8fxgri5kqs5gy1hn-unit-script-initrd-nixos-activation-start/bin/initrd-nixos-activation-start
Feb 21 08:16:37 localhost systemd[1]: initrd-nixos-activation.service: Forked /nix/store/ck5cf7fg48r7jh1w8fxgri5kqs5gy1hn-unit-script-initrd-nixos-activation-start/bin/initrd-nixos-activation-start as 486
Feb 21 08:16:37 localhost systemd[1]: initrd-nixos-activation.service: Changed dead -> start
Feb 21 08:16:37 localhost systemd[1]: Starting NixOS Activation...
Feb 21 08:16:37 localhost (on-start)[486]: Found cgroup2 on /sys/fs/cgroup/, full unified hierarchy
Feb 21 08:16:37 localhost (on-start)[486]: Found cgroup2 on /sys/fs/cgroup/, full unified hierarchy
Feb 21 08:16:37 localhost initrd-nixos-activation-start[486]: booting system configuration /nix/store/vh11rbcx3w3innm2q2x2rsnydlynlg1p-nixos-system-zebul-24.05.20240218.58a3738
Feb 21 08:16:37 localhost initrd-nixos-activation-start[486]: running activation script...
Feb 21 08:16:38 localhost initrd-nixos-activation-start[517]: setting up /etc...
Feb 21 08:16:38 localhost systemd[1]: initrd-nixos-activation.service: Child 486 belongs to initrd-nixos-activation.service.
Feb 21 08:16:38 localhost systemd[1]: initrd-nixos-activation.service: Main process exited, code=exited, status=0/SUCCESS (success)
Feb 21 08:16:38 localhost systemd[1]: initrd-nixos-activation.service: Deactivated successfully.
Feb 21 08:16:38 localhost systemd[1]: initrd-nixos-activation.service: Service will not restart (restart setting)
Feb 21 08:16:38 localhost systemd[1]: initrd-nixos-activation.service: Changed start -> dead
Feb 21 08:16:38 localhost systemd[1]: initrd-nixos-activation.service: Job 33 initrd-nixos-activation.service/start finished, result=done
Feb 21 08:16:38 localhost systemd[1]: Finished NixOS Activation.
Feb 21 08:16:38 localhost systemd[1]: initrd-nixos-activation.service: Consumed 136ms CPU time.
Feb 21 08:16:38 localhost systemd[1]: initrd-nixos-activation.service: Releasing resources...
Feb 21 08:16:38 zebul systemd[1]: initrd-nixos-activation.service: Collecting.
```

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
