From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Fri, 28 Jul 2023 01:49:44 +0000
Message-ID: <244737.c1654856778@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1654856778
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm leaning more towards suspecting @someplaceguy's change being the correct fix, and basically being a missed part of the other change.

```text
❯ systemctl show systemd-udev-settle.service | egrep -i '(require|want|depend|before|after)'
RemainAfterExit=yes
Requires=system.slice
Wants=systemd-udevd.service
RequiredBy=zfs-import-bpool.service
Before=zfs-mount.service sysinit.target zfs-import-bpool.service
After=systemd-udev-trigger.service systemd-journald.socket system.slice
DefaultDependencies=no
```

Note that settle only 'wants', not 'requires', the udev service itself.

This system happens to be one where I haven't yet migrated the partitioning away from grub+bpool to systemd-boot+ESP-only, and I note that there's a bunch of stuff in here related to bpool.  I'm going to build an update for another system that has been migrated, and see how these dependencies fall out in that case.  It might explain why @ElvishJerricco hasn't seen this problem.
