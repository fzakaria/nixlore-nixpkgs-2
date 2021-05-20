From: "syncom" <syncom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Use fixed-order mcopy instead of file globbing
Date: Thu, 20 May 2021 06:39:46 +0000
Message-ID: <119657.c844754482@nixpkgs.nixlore.dev>
In-Reply-To: <119657@nixpkgs.nixlore.dev>
References: <119657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119657#issuecomment-844754482
X-GitHub-Login: syncom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to reproduce the non-determinism in a CentOS 7 VM. I think I might know what's causing the problem after some investigation. I believe [this line of code](https://github.com/NixOS/nixpkgs/blob/e3cd6444584dc2d018a39ad7f94769caf043e621/nixos/modules/installer/cd-dvd/iso-image.nix#L408) is not very deterministic, and the value of `du` output depends on the underlying file system. In the CentOS case, the file system is `XFS`. In the Ubuntu case, the file system is `EXT4`. As a result, during the ISO build, I saw in the CentOS case (XFS)
```
Usage size: 20005279
Image size: 22020096
```
and in the Ubuntu case (EXT4).
```
Usage size: 20021499
Image size: 23068672
```

As a consequence, `boot/efi.img` is 21MB in a CentOS build, and 22Mb in a Ubuntu build (the extra 1MB are zero padded).

A workaround to make the ISO build more deterministic is to replace the aforementioned line of code with the following
```
usage_size=$(( $(du -s --block-size=1M --apparent-size . | tr -cd '[:digit:]') * 1024 * 1024 ))
```
Here, we simply round up the disk usage size to the nearest multiple of 1MB. I tested this workaround in a local build, and found out that it produces identical `boot/efi.img`, `isolinux/isolinux.bin`, and `.boot.cat` on CentOS and Ubuntu. Note that the workaround won't make it 100% reproducible, but will increase the probability of getting deterministic builds across different file systems. However, even with a workaround like this, I'm afraid there may still be other reproducibility issues associated with file system differences. As a matter of fact, I got different `iso/nix-store.squashfs` files on CentOS and Ubuntu, and saw file size differences on files inside the squashfs, with and without the above workaround.

Because 
- the `du` and file system related reproducibility issue is somewhat independent of the problem this pull request is trying to solve,
- I'm confident that we are able to get deterministic ISO builds across different Ubuntu systems (it would also be great if you could independently verify this on a Ubuntu system, @misuzu), and
- without this change, I got different ISO builds across different Ubuntu systems
I feel that the change proposed in this PR will still be worthwhile, for it **increases** determinism. And the other issue may be addressed separately, in a different pull request. What do you think, @misuzu ?
