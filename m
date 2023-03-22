From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: use the correct ZFS version
Date: Wed, 22 Mar 2023 07:13:59 +0000
Message-ID: <195805.c1479023808@nixpkgs.nixlore.dev>
In-Reply-To: <195805@nixpkgs.nixlore.dev>
References: <195805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195805#issuecomment-1479023808
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GRUB reads ZFS pools with its own read-only filesystem driver, see [1](https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/fs/zfs) and [2](https://git.savannah.gnu.org/cgit/grub.git/tree/include/grub/zfs).  Any ZFS filesystem must be created with option ``compatibility=grub2`` to be used with GRUB, see [3](https://github.com/openzfs/zfs/blob/master/cmd/zpool/compatibility.d/grub2).  Therefore building GRUB against zfsUnstable would not affect GRUB support for ZFS in any way.
