From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS enabled in nixos/modules/profiles/base.nix breaks linuxPackages_latest
Date: Thu, 01 Sep 2022 16:43:58 +0000
Message-ID: <189184.c1234529379@nixpkgs.nixlore.dev>
In-Reply-To: <189184@nixpkgs.nixlore.dev>
References: <189184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189184#issuecomment-1234529379
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Its that if you're not even using zfs you still have to set it to the zfs latestCompatibile etc kernel or remove it from boot.supportedFilesystems by hand

This is one of the issues with using a kernel module that lives outside of the kernel code base.

Either we should retain `zfs` support, but delegate the kernel version to zfs; or we should remove zfs from the latest build; or we should just publish a zfs specific version.

Personally, I don't think most users will notice that the kernel version lags behind a week or two each kernel release. So I would prefer the *"`zfs` is included, and we have a slightly stale latest kernel until zfs gets updated"* model.

Unless zfs gets added to the kernel, I don't think anyone is going to be happy in all cases.
