From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Mon, 24 Jul 2023 05:23:04 +0000
Message-ID: <244737.c1647228170@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1647228170
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does no one else have this problem?

I don't know exactly, but if you add `rd.systemd.log_level=debug` as a kernel command line parameter and post your logs, we could look and see why this doesn't happen to you.

But I can tell you that the only two times that my system did not unmount `/run/wrappers` when I enabled systemd in initrd, it was because some filesystems under `/sysroot/` could not be unmounted due to them being busy:

```
2023-07-23T20:15:03.278771+00:00 wizylap daemon.info umount[1778]: umount: /sysroot/dev: target is busy.
(...)
2023-07-23T20:15:03.278787+00:00 wizylap daemon.info umount[1779]: umount: /sysroot/run: target is busy.
(...)
```

So perhaps your boot is working correctly by accident, not because everything is configured properly.

Or perhaps your configuration is different from mine in some important way. But we won't know until we can compare our logs.

> Why is everything else also being unmounted? That is positively antithetical to the dependency relationship between initrd-switch-root.service and initrd-fs.target.

I don't understand this question. As far as I can see, they are being unmounted because `systemd-fstab-generator` cannot find any entries in either `/etc/fstab` nor `/nix/store/s43k33w1p9dqnb030w5yrwv48pjvr49x-initrd-fstab`, except for the root entry that I mentioned.

Since `systemd-fstab-generator` cannot find any entries for any filesystems, the dependencies between their mount units and `initrd-fs.target` are not being added.

This explains why the `systemctl isolate` command stops all these units even though `initrd-fs.target` is a dependency.

It does not matter that `initrd-fs.target` is a dependency because the dependencies between `initrd-fs.target` and the the mount units do not exist, which is why the mount units are getting stopped.
