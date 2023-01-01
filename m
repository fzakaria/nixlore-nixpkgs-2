From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown: Protect system from make-initrd-ng
Date: Sun, 01 Jan 2023 22:19:18 +0000
Message-ID: <185085.c1368551826@nixpkgs.nixlore.dev>
In-Reply-To: <185085@nixpkgs.nixlore.dev>
References: <185085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185085#issuecomment-1368551826
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight
> For whether we should combine the initramfs and shutdownramfs and use the same one like dracut, we would need to make sure systemd-shutdown gets copied to `/shutdown` in both the old stage-1 initramfs and the experimental systemd-based initramfs (but that doesn't seem like it would be much trouble and there should be no other requirements)

This sounds good and adding a `shutdown` symlink is almost always free.
- Old stage-1 initramfs [comes with `udevd` aka. `systemd`](https://github.com/NixOS/nixpkgs/blob/e182da8622a354d44c39b3d7a542dc12cd7baa5f/nixos/modules/system/boot/stage-1.nix#L12). `udevadm` pulls in almost all `systemd` dependencies.
- Systemd-based initrd, of course, has systemd.

The only difficulty is that `initrd` is non-trivial to unpack. It may have arbitrary `boot.initrd.prepend`s and a custom `boot.initrd.compressor`.

> ..., so separating them would mean less copying at shutdown since that ramfs is much smaller alone. So I would lean slightly towards separating them (at the cost of taking up more store space), but I doubt I'll notice the difference much either way.

Note that here we are copying to tmpfs, which is effectively (cached) file reads. The time cost is negligible, if it succeeds.
