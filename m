From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to resume from hibernate with systemd initrd using btrfs
Date: Sun, 29 Jan 2023 00:23:29 +0000
Message-ID: <213122.c1407520346@nixpkgs.nixlore.dev>
In-Reply-To: <213122@nixpkgs.nixlore.dev>
References: <213122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213122#issuecomment-1407520346
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be an instance of a problem I've known about for a while but never opened an issue about since it didn't seem to affect anything in reality. Specifically, you'll notice this in the log of that test:

```
resume # [    0.948879] systemd[1]: Found device /dev/vda1.
resume # [    0.949179] systemd[1]: Mounting /sysroot...
resume # [    0.949847] systemd[1]: Starting Resume from hibernation using device /dev/vda1...
resume # [    0.951809] systemd-hibernate-resume[115]: Could not resume from '/dev/vda1' (254:1).
```

Notice that it tries to mount `/sysroot` (the initrd mountpoint for the root fs) at the same time that it starts the hibernate-resume service. In theory, this is very bad. You should never attempt to resume after any file system has already started being mounted. In practice it's basically ok because they happen simultaneously enough that I haven't observed any problems in all my testing. But we really shouldn't be allowing this.

In this case, it's causing resume to fail, presumably because the kernel is refusing to resume from a block device it knows its already trying to mount; i.e. `Mounting /sysroot...` is using the same block device as `Starting Resume ...`, whereas it wouldn't be with a separate swap device. So in a way, you're being protected from a bug in NixOS! And I can confirm that the same happens with a swapfile on ext4 instead of btrfs.

I've always meant to fix it, but it's not exactly clear how to do so. Incidentally, #208269 will sort of *accidentally* fix it for file systems that we `fsck`, because it imposes an ordering `hibernate-resume -> local-fs-pre -> fsck -> mount`. Right now, the mount unit has no ordering against `hibernate-resume` or `local-fs-pre` (a very [silly exception for initrd in systemd](https://github.com/systemd/systemd/blob/b52031dbbcabe4b1e3016ba64d4a2822740188bc/src/core/mount.c#L484-L490) that I'd like to remove). But we [don't `fsck` btrfs](https://github.com/NixOS/nixpkgs/blob/2abfd9bd1cc2900f9b518b31c329cd0be6860ed0/nixos/modules/tasks/filesystems.nix#L158), so that PR wouldn't fix it for you anyway.

I think what we *probably* ought to do (until systemd fixes its initrd `local-fs-pre` ordering) is add an override on `systemd-hibernate-resume@.service` that sets `Before=sysroot.mount`. It's not *exactly* correct, but it should be entirely effective. In the meantime, adding the `"x-systemd.after=local-fs-pre.target"` option to your root fs would also fix it.
