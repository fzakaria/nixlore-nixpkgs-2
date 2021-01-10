From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] Backport ZFS update in preparation for 5.10 bump
Date: Sun, 10 Jan 2021 19:46:21 +0000
Message-ID: <108944.c757532602@nixpkgs.nixlore.dev>
In-Reply-To: <108944@nixpkgs.nixlore.dev>
References: <108944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108944#issuecomment-757532602
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu The test passes for me locally:

```
nixpkgs on  pr-108944 λ nix-build ./nixos/release.nix -A tests.zfs.unstable.x86_64-linux
...
machine # [   19.117462] dhcpcd[990]: eth0: adding default route via fe80::2
machine # [   19.362872] zed[991]: eid=1 class=pool_create pool='rpool'
machine # [   20.059297] zed[1044]: eid=2 class=history_event pool='rpool'
machine # [   20.085840] zed[664]: Missed 1 events
(1.78 seconds)
machine: must succeed: zfs create -o mountpoint=legacy rpool/root
(0.26 seconds)
machine: must succeed: mount -t zfs rpool/root /tmp/mnt
(0.07 seconds)
machine: must succeed: udevadm settle
(0.08 seconds)
machine: must succeed: umount /tmp/mnt
machine # [   20.600575] systemd[1]: tmp-mnt.mount: Succeeded.
(0.08 seconds)
machine: must succeed: zpool destroy rpool
machine # [   20.726437] systemd[1]: tmp-mnt-rpool.mount: Succeeded.
(0.20 seconds)
machine: must succeed: udevadm settle
(0.07 seconds)
(23.30 seconds)
test script finished in 23.35s
cleaning up
killing machine (pid 6)
(0.00 seconds)
/nix/store/gysai8sqhlyx07wy0syd6va1y7a4jbbh-vm-test-run-zfs-unstable

nixpkgs on  pr-108944 took 16m 39s λ echo $?
0
```
