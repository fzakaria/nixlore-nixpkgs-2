From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modprobe: add boot.initrd.extraModprobeConfig option
Date: Mon, 02 Jan 2023 14:42:55 +0000
Message-ID: <145013.c1369002716@nixpkgs.nixlore.dev>
In-Reply-To: <145013@nixpkgs.nixlore.dev>
References: <145013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145013#issuecomment-1369002716
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a simple question as a NixOS on ZFS root user which doesn't seem to be answered anywhere in this long thread:

Where the heck should I put my zfs configuration so that it applies as soon as possible and persists all the way to me being logged in, but without messing anything else up? `boot.extraModprobeConfig`? `boot.initrd.extraModprobeConfig`? `boot.kernelParams`? Or somewhere else? I'm talking about tunables like `zfs_arc_max`, `zfs.l2arc_mfuonly`, `l2arc_write_max`, `l2arc_headroom` etc.? (I'm aware that if they're in `kernelParams` they need to be prefixed with `zfs.` and if in `extraModprobeConfig` they need to be in a list of arguments after `options zfs ...`.)
