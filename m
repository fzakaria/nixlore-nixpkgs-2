From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown: Protect system from make-initrd-ng
Date: Sun, 01 Jan 2023 21:19:33 +0000
Message-ID: <185085.c1368539756@nixpkgs.nixlore.dev>
In-Reply-To: <185085@nixpkgs.nixlore.dev>
References: <185085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185085#issuecomment-1368539756
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like we should probably pre-generate a shutdownramfs with `make-initrd-ng` and keep it in the store, since the size really is pretty small when compressed and avoids the need to have `make-initrd-ng` on the built system, ~~which is larger than the shutdownramfs itself would be (`make-initrd-ng` is 31.66 MiB on my system but like @oxalica my shutdownramfs is 21 MiB uncompressed)~~ Edit: Ignore that last bit, I was measuring closure size which is mostly glibc which would always be on the system anyway -- the actual size difference is just 850 KiB to have make-initrd-ng on the system

For whether we should combine the initramfs and shutdownramfs and use the same one like dracut, we would need to make sure systemd-shutdown gets copied to `/shutdown` in both the old stage-1 initramfs and the experimental systemd-based initramfs (but that doesn't seem like it would be much trouble and there should be no other requirements)

My initramfs (systemd-based) is 59 MiB uncompressed and my shutdownramfs is 21 MiB uncompressed, so separating them would mean less copying at shutdown since that ramfs is much smaller alone. So I would lean slightly towards separating them (at the cost of taking up more store space), but I doubt I'll notice the difference much either way
