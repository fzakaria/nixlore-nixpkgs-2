From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Mon, 24 Jul 2023 06:12:52 +0000
Message-ID: <244737.c1647276569@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1647276569
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `systemd-fstab-generator.c` file contains the following comment, which provides more insight:

```C
/* If arg_sysroot_check is false, run as generator in the usual fashion.
 * If it is true, check /sysroot/etc/fstab for any units that we'd want to mount
 * in the initrd, and call daemon-reload. We will get reinvoked as a generator,
 * with /sysroot/etc/fstab available, and then we can write additional units based
 * on that file. */
```

As far as I can tell, `systemd-fstab-generator` gets called with `arg_sysroot_check = true` as part of the `initrd-parse-etc.service`.

This does not find any filesystems except for the root fs, and even if it did, it wouldn't actually add any dependencies between the mount units and `initrd-fs.target`, but I think that's actually what it's supposed to do.

However, it should trigger a daemon reload after `/sysroot` has been mounted, which would then reinvoke `systemd-fstab-generator` as an actual unit (and dependency) generator, which would then find the filesystem entries in `/sysroot/etc/fstab`.

In my system, I can confirm that the daemon reload is correctly triggered and that this happens after `/sysroot` has been mounted. So far so good.

However, I am not sure how `systemd-fstab-generator` is supposed to be reinvoked as an actual generator nor am I sure whether this is happening on my system.
