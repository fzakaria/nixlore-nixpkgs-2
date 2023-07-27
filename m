From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: Fail on boot due to `zfs` mount point being non-empty
Date: Thu, 27 Jul 2023 07:52:21 +0000
Message-ID: <212762.c1653085641@nixpkgs.nixlore.dev>
In-Reply-To: <212762@nixpkgs.nixlore.dev>
References: <212762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212762#issuecomment-1653085641
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The non-empty mount point bit is a red herring, I see the same issue (`mountpoint or dataset is busy` leading to `local-fs.target` failure) with one specific dataset as well, but I am fairly certain it is some sort of odd race condition with systemd mounting.

Also, unfortunately `nixos/modules/system/boot/stage-1.nix` makes use of the `zfsutil` option to determine whether or not the `mount.zfs` helper is required to mount a given filesystem. It probably shouldn't; we should likely just *always* use the helper for zfs filesystems, relying on `fsType = zfs` instead of a mount point.

I think the best solution to this is likely implementing #62644, as that would allow sane integration of systemd mounts with zfs mount configuration, without having to fall back to using only legacy mounts. I'm testing it out locally at the moment, and so far so good, but given the issue is racey to begin with I can't be certain as of yet that it is solved...
