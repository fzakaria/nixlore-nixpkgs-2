From: "bronson" <bronson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 15:36:51 +0000
Message-ID: <175128.rc884289526@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884184474@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884184474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884289526
X-GitHub-Login: bronson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,49 @@
> [...]
> +
> +## Creating bootable USB flash drive from Terminal on macOS {#sec-booting-from-usb-macos}
> +
> +Use the `dd` utility to write the image to the USB flash drive. Unmount the disk before.
> +
> +```ShellSession
> +diskutil unmountDisk diskX
> +sudo dd if=<path-to-image> of=/dev/rdiskX bs=1m

dd defaults to bs=512, which is really slow:

```txt
# transfer 1GB with bs=4m
% time dd if=/dev/zero of=/dev/null bs=4194304 count=256
256+0 records in
256+0 records out
1073741824 bytes transferred in 0.043489 secs (24689975261 bytes/sec)
dd if=/dev/zero of=/dev/null bs=4194304 count=256
0.00s user 0.04s system 96% cpu 0.046 total

# transfer 1GB with bs=512 (the default)
% time dd if=/dev/zero of=/dev/null bs=512 count=2097152
2097152+0 records in
2097152+0 records out
1073741824 bytes transferred in 16.644957 secs (64508538 bytes/sec)
dd if=/dev/zero of=/dev/null bs=512 count=2097152 
0.91s user 13.67s system 87% cpu 16.648 total
```

So on this hypothetical zero-latency disk, bs=4M produces around a 350X speedup. On actual disks I've seen 10X faster.

If the issue is Gnu vs. BSD suffixes, can you use `bs=4194304`? Or `bs=1048576` would be about the same speed and more recognizable.
