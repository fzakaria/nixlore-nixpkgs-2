From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Wed, 26 Jul 2023 03:51:18 +0000
Message-ID: <244737.c1650936843@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1650936843
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I'm finally pretty sure that I've found the root cause of this issue. I'm finally posting this comment from a NixOS system that has booted correctly with systemd in initrd for the first time since I've been trying. That is, `/run/wrappers` and `/nix/store` have now been properly mounted during boot, finally.

I don't think I could've figured this out without looking at the graph of systemd units and their dependencies/requirements, containing all the units in the initrd that are relevant.

The graph of dependencies I'm referring to is similar to the ones I posted in #245089. However, I've made the following improvements:

1. Instead of obtaining the graph from the emergency shell after `initrd-switch-root.service` has failed (due to the problem in #245089), I've obtained it from the emergency shell that started due to changing `initrd-cleanup.service` so that it contains `ExecStart=/bin/false` instead of `ExecStart=systemctl --no-block isolate ...`.

This means that I've ensured that `initrd-cleanup.service` always fails and never calls `systemd isolate`. This also allows me to log into the emergency shell and get the graph of dependencies at just the right point in the boot process.

In other words, this is a great improvement because it means that I've obtained the graph just before systemd was going to misbehave, which means that the filesystems are still mounted and we can inspect their dependencies properly to see which dependencies/requirements could cause them to be unmounted by the `systemctl isolate` command.

2. I've removed a lot of irrelevant clutter, by not only filtering out the edges representing ordering between units (it's clear that the ordering is not actually the problem, the problem is that the mount units are being stopped when they shouldn't), but I've also filtered out other irrelevant units like all those temporary mountpoints I've created so that I could run `systemd-analyze` to obtain the graph of dependencies, all the `shutdown.target` conflict dependencies (it's clear that `shutdown.target` is not the problem, as we are booting rather than shutting down), all the emergency shell related dependencies (not really relevant either) and also all the `umount.target` conflicts.

The `umount.target` conflicts I'm referring to is the `Conflicts=umount.target` clause that each mount unit seems to "invisibly" contain (I say invisibly because I can't see it with e.g. `systemctl cat run-wrappers.mount`, but it can be seen with `systemd-analyze dot | grep run-wrappers.mount`).

Anyway, I think these conflicts are not really relevant because AFAIU they only exist to ensure that if `umount.target` is started, then all the mount units are stopped (i.e. all the filesystems are unmounted). 

This may appear to be suspiciously related to the problem I'm experiencing in this issue, because all (or almost all) the filesystems are in fact being unmounted, but I don't think it's related because `umount.target` has no other dependency except for these conflicts clauses (apart from a `shutdown.target` dependency that I had removed, I suppose... IIRC `umount.target` exists because it's supposed to be started during shutdown).

That said, besides the mount units, it does also conflict with `systemd-cryptsetup@root.service`, but I don't think that's problematic (?). Anyway, these edges were also cluttering the graph visualization and I don't think they are relevant.

So here's the new graph visualization I've obtained after all these improvements:

[deps-stripped.pdf](https://github.com/NixOS/nixpkgs/files/12167257/deps-stripped.pdf)

Now, even with this improved visualization, it's not immediately clear what the problem is. But after some analysis I think it's pretty clear what is going on.

Here's what I think is happening during the boot process, in order:

1. First of all, I think everything works perfectly fine until we reach `initrd-cleanup.service`.
2. `initrd-cleanup.service`, as mentioned multiple times, starts the `systemctl --no-block isolate initrd-switch-root.target` command. So far so good.
3. This means that systemd was ordered to do the following:
   1. start `initrd-switch-root.target`
   2. stop everything that is not required or wanted by `initrd-switch-root.target`, or required/wanted by its requirements/wants, etc (recursively).
4. (We are still good up to this point)
5. `initrd-switch-root.target` "wants" `initrd-udevadm-cleanup-db.service` to start, so systemd starts making preparations to start it. This is normal and has been part of the upstream systemd boot process for at least 7 years.
6. `initrd-udevadm-cleanup-db.service` conflicts with `systemd-udev-settle.service`, so it cannot start until the latter is stopped, which means systemd starts making preparations to stop `systemd-udev-settle.service`. This is also normal and has been part of the upstream systemd boot process for at least 4 years.
7. However, `systemd-udev-settle.service` cannot stop immediately because `zfs-import-rpool.service` requires it. This is when things start to go wrong. Since systemd is making preparations to stop `systemd-udev-settle.service`, it now decides to stop `zfs-import-rpool.service`, because the former cannot stop without the latter stopping first.
8. `zfs-import-rpool.service` is a required dependency of `sysroot.mount`, which means that in order to stop `zfs-import-rpool.service`, systemd has to unmount `/sysroot` first. But of course, in order to unmount `/sysroot`, systemd has to unmount all the filesystems inside `/sysroot` first, including `/sysroot/tmp/wrappers` and `/sysroot/nix/store`.

So basically, it appears that stopping `systemd-udev-settle.service` is part of the normal, upstream systemd-in-initrd boot process, but since the ZFS root pool import service "requires" this udev service, then the service that imports the root pool is stopped as well, and this in turn causes all the mount units to be stopped as well (i.e. it causes the filesystems to  be mounted).

So if I'm diagnosing this issue correctly, it means that #245089 has exactly the same root cause as this one, and it also appears that this issue is 1) NixOS-specific, 2) only triggered if you enable the systemd-in-initrd option, and also 3) only triggered if you use a ZFS root filesystem (well, similar issues could happen as well if you have some non-root ZFS filesystems, like `/nix/store`).

To test whether my theory was right, I applied this simple one-line patch to nixpkgs:
```diff
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 1ab277a9907e..9533bdd41468 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -113,7 +113,7 @@ let
       # we need systemd-udev-settle to ensure devices are available
       # In the future, hopefully someone will complete this:
       # https://github.com/zfsonlinux/zfs/pull/4943
-      requires = [ "systemd-udev-settle.service" ];
+      wants = [ "systemd-udev-settle.service" ];
       after = [
         "systemd-udev-settle.service"
         "systemd-modules-load.service
```

This appears to have fixed the issue for me (I've made no other change).

What this patch does is pretty obvious: it makes `systemd-udev-settle.service` a "wanted" dependency of the services that import ZFS pools rather than a "required" dependency.

This means that if possible, `systemd-udev-settle.service` will still be started before the ZFS pool import services, but it also means two other important things:

1. If `systemd-udev-settle.service` is stopped, there is no need to stop the ZFS pool import services. This means that the filesystems that depend on these ZFS import services will not be stopped as well (in a sort of chain reaction). This should fix the problem I was experiencing.
2. As I understand it, if `systemd-udev-settle.service` fails, then the ZFS pool import services will be started anyway. This is a side effect of changing "requires" -> "wants", but not necessarily what was intended to fix the problem. This may or may not be a problem (I really don't know).

So, as you've probably figured out, I'm not entirely sure that my "fix" is correct, as there are other possible ways to fix the same issue. For example, as you can see from the graph of dependencies, an alternative way of fixing the problem would be to make `sysroot.mount` "want" `zfs-import-rpool.service` (instead of "require"), but this could have its own problems as well, as `sysroot.mount` would start when `zfs-import-rpool.service` fails, and `zfs-import-rpool.service` would always be stopped before switching the root.

So I'm hoping someone like @ElvishJerricco could step in and see whether my fix is enough or if there's a better way to fix it.

Anyway, I hope this is it, finally, and if so, thanks for everything and I'm really sorry for all the noise I've caused while trying to debug these two issues (including all my extremely long comments, many of which about irrelevant points)...
