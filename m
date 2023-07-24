From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange nondeterministic boot failure when `boot.initrd.systemd.enable=true`
Date: Mon, 24 Jul 2023 04:31:58 +0000
Message-ID: <245089.c1647190953@nixpkgs.nixlore.dev>
In-Reply-To: <245089@nixpkgs.nixlore.dev>
References: <245089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245089#issuecomment-1647190953
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I may have found another clue that `systemd-fstab-generator` may not be adding the proper dependency between `sysroot.mount` and `initrd-root-fs.target`, which likely explains why the `systemctl isolate` command is stopping `sysroot.mount`  just before switching the root.

I haven't been able to reproduce this issue with `rd.systemd.log_level=debug` yet, but when I boot with this parameter, I see the following messages in my logs by `systemd-fstab-generator`:

```
2023-07-24T01:16:24.597166+00:00 wizylap daemon.debug systemd-fstab-generator[116]: Could not find a root= entry on the kernel command line.
2023-07-24T01:16:24.597170+00:00 wizylap daemon.debug systemd-fstab-generator[116]: Parsing /etc/fstab...
2023-07-24T01:16:24.597176+00:00 wizylap daemon.debug systemd-fstab-generator[116]: Parsing /nix/store/s43k33w1p9dqnb030w5yrwv48pjvr49x-initrd-fstab...
2023-07-24T01:16:24.597180+00:00 wizylap daemon.debug systemd-fstab-generator[116]: Failed to read symlink target for /, using as-is: No such file or directory
2023-07-24T01:16:24.597184+00:00 wizylap daemon.debug systemd-fstab-generator[116]: Found entry what=rpool where=/ type=zfs makefs=no growfs=no pcrfs=no noauto=no nofail=no
```

Notice how it detects my root filesystem correctly but apparently it detects it with the `/` mountpoint and it doesn't find any filesystem as being mounted in `/sysroot` (hence why there's only a line with `where=/` but no lines with `where=/sysroot`).

This is very likely to mean that the root filesystem was found in the `parse_fstab()` function, not in the `add_sysroot_mount()` function of `fstab-generator.c`.

In fact, that's what the log indicates by the message `Parsing /nix/store/...initrd-fstab`. This file contains the following:
```
rpool / zfs x-initrd.mount,relatime 0 0
```

If my system had a `root=` kernel command line parameter, then `add_sysroot_mount()` would have printed `where=/sysroot`.

So I wonder if the above file should have contained `/sysroot` as the mountpoint instead of `/`?
