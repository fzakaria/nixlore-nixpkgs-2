From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ZFS in combination with suspend to disk may cause filesystem corruption
Date: Sun, 06 Dec 2020 22:32:01 +0000
Message-ID: <106093.c739576073@nixpkgs.nixlore.dev>
In-Reply-To: <106093@nixpkgs.nixlore.dev>
References: <106093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106093#issuecomment-739576073
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTRFS is native to Linux, so its suspension mechanism and Linux's were (presumably) always set up to work with each other. On the other hand, ZFS's suspension code has not yet been hooked up to Linux's properly: <https://github.com/openzfs/zfs/issues/260>.

I agree that—
> […] NixOS should disable the combination of ZFS and hibernation. […] At least there should be a warning.

One potential problem seems to be that there seem to be multiple packages that can cause suspension. In my NixOS configuration, I tell [logind](https://github.com/8573/nixos-config/blob/64ebe1325f14c94cbb1d95938701fe020a6cb0f7/sections/services/logind/default.nix#L5-L10) and [GDM](https://github.com/8573/nixos-config/blob/68805d992a826c34d86f6c06f3b5691a9bc3d95c/sections/services/xserver/default.nix#L24-L25) not to suspend, but I don't know whether that's everything that might cause suspension.
