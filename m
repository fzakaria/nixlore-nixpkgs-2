From: "r2r-dev" <r2r-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Mon, 17 May 2021 09:59:35 +0000
Message-ID: <108984.c842192023@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-842192023
X-GitHub-Login: r2r-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup. I've prepared 2 test branches:
1. Based mostly on stuff mentioned in this issue, as well as my fix for virtfs.
 - https://github.com/r2r-dev/nixpkgs/commits/qemu-darwin-fixes
 can be tested via:
- https://github.com/r2r-dev/nixos-shell/commit/95b586bd5aef938a64ce2a9e9b61c99c9da936a2

2. With additional patches for M1, and vmnet device adapter:
- https://github.com/r2r-dev/nixpkgs/commits/wip-qemu-darwin-fixes 
can be tested via:
- https://github.com/r2r-dev/nixos-shell/commit/1f53a820f1570f9e75263e6a69103465e0cf2c46

Obviously, both of these branches aren't pretty and surely will need some cleanup.

Some remarks:
- Qemu's v9fs requires additional patching (see 1st branch). Without it, any `getdents` or `getdents64` syscalls on shared filesystem will result in a deadlock.
- overlayfs won't work on top of v9fs mounts. It seems that v9fs cannot handle xattrs querying. This can be fixed by mounting lower-dir with `-o version=9p2000.u`. However, even though I managed to boot into VM, it was quite unstable. In order to mitigate that I used squashfs-based /nix/store instead of one mounted from host.

Refs: https://github.com/Mic92/nixos-shell/issues/16
