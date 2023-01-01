From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown: Protect system from make-initrd-ng
Date: Sun, 01 Jan 2023 18:19:09 +0000
Message-ID: <185085.c1368503199@nixpkgs.nixlore.dev>
In-Reply-To: <185085@nixpkgs.nixlore.dev>
References: <185085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185085#issuecomment-1368503199
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got here since it turns out I need to cross-compile `rustc` just for a shutdown script targeting Raspberry Pi. I think we should try to reuse the startup initramfs for `boot.initrd.systemd.enable = true` users and generated a new one at build-time rather than run-time. The two points you listed against pre-running `make-initrd-ng` don't really convince me.

> 1. It adds the shutdown ramfs to the store, which takes up unnecessary space.

In my laptop setup, the generated `/run/initramfs` takes about 21MB without compression, or 6.4MB with `xz`, 8.5M with `zstd`/`gzip`. It's pretty acceptable. Note that for extreme embedded devices, this initramfs could be disabled anyway if needed.

> 2. We have to copy anyway. Whether it's `rsync` or `make-initrd-ng`, something has the potential to go break things.

IMO, `make-initrd-ng` is less reliable than a simple `cp` or `rsync`. It does more complicated logic and is only used by NixOS -- unlike the latter ones.
