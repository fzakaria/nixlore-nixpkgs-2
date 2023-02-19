From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-shutdown: use prebuilt shutdown ramfs derivation
Date: Sun, 19 Feb 2023 15:49:39 +0000
Message-ID: <216866.c1436022842@nixpkgs.nixlore.dev>
In-Reply-To: <216866@nixpkgs.nixlore.dev>
References: <216866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216866#issuecomment-1436022842
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could always copy the files out of the initrd _during initrd_ so that we don't have to think about any kind of archive format stuff. Of course that relies on those files remaining intact all along until shutdown. Could mount the tmpfs at `/run/initramfs` with `ro` though I guess. Not sure...

Yeah I just worry that it may disappear while a user is mucking with mounts or something, but perhaps if they are mucking with that it's their own fault if shutdown can't pivot to back to initrd... (it's not like that's fatal, systemd just will silently not use it if `/run/initramfs/shutdown` does not exist)

> ~I'd like to know how other distros do this part, if at all.~ Ah, you pointed out in the other PR that they extract the initrd from the initrd manually. Looks like [they do this at shutdown via `ExecStop` on an otherwise dummy `oneshot` service that's started at boot with `RemainAfterExit=yes`](https://github.com/dracutdevs/dracut/blob/42e8f17c2481d33a3d6ba23f653c835e0cda6994/modules.d/98dracut-systemd/dracut-shutdown.service#L15)

Yes and dracut does so via trying multiple different directories for the initrd associated with the running kernel version, using their own skipcpio executable (which I may extract to a separate output or even derivation from the dracut derivation in nixpkgs), and then trying different compression programs until one works

Which seems fragile and we can probably do a lot better than that given we'll have `/run/booted-system/initrd` guaranteed available and can theoretically know the compressor used (although we probably can't support an arbitrary compressor and also for u-boot systems that initrd link is only to the u-boot image and the original initramfs file is not in the output and idk whether that matters or not because I've never mucked with u-boot)

---

So I'll look more at this soon and may just implement a sketchy `/run/initramfs` dir/mount during bootup that it gets copied to (tbh I wonder if you can have the original initramfs `/` remounted at `/run/initramfs` during the pivot and prevent the kernel from freeing it :thinking:)
