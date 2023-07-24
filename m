From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Mon, 24 Jul 2023 05:03:32 +0000
Message-ID: <244737.c1647214083@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1647214083
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this were a problem, _no configuration with systemd initrd would work_. But in fact, `initrd-switch-root.service` has `Wants=initrd-fs.target`, which keeps FSes around upon `isolate`.

But `initrd-fs.target` does not contain any dependencies on the `sysroot-run-wrappers.mount` unit.

This is what the `systemd.special` man page says:
```
      initrd-fs.target
           systemd-fstab-generator(3) automatically adds dependencies of type Before= to sysroot-usr.mount and all mount points found in /etc/fstab that have the
           x-initrd.mount mount option set and do not have the noauto mount option set.
```

So, the dependency between the `sysroot-run-wrappers.mount` unit and the `initrd-fs.target` unit is supposed to be added by `systemd-fstab-generator`.

But as you can see from the logs, `systemd-fstab-generator` does not find the `/run/wrappers` filesystem.

In fact, if you search for `Found entry` in the latest debug log that I posted, only this is found:
```
586:2023-07-24T01:16:24.597184+00:00 wizylap daemon.debug systemd-fstab-generator[116]: Found entry what=rpool where=/ type=zfs makefs=no growfs=no pcrfs=no noauto=no nofail=no
11718:2023-07-24T01:16:25.002735+00:00 wizylap daemon.debug systemd-sysroot-fstab-check[667]: Found entry what=rpool where=/ type=zfs makefs=no growfs=no pcrfs=no noauto=no nofail=no
11965:2023-07-24T01:16:25.012049+00:00 wizylap daemon.debug systemd-fstab-generator[672]: Found entry what=rpool where=/ type=zfs makefs=no growfs=no pcrfs=no noauto=no nofail=no
```

(And I think even this entry is wrong because I think it should be `where=/sysroot`, not `where=/`).
