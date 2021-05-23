From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iso-image: Fix issues with UEFI installer image
Date: Sun, 23 May 2021 09:40:22 +0000
Message-ID: <124076.c846534047@nixpkgs.nixlore.dev>
In-Reply-To: <124076@nixpkgs.nixlore.dev>
References: <124076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124076#issuecomment-846534047
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me, but only by accident: the `nixos-installer-image` marker file ends up on both `(hd0)` and `(hd0,msdos2)`, so whichever GRUB tries first is picked. We should make sure to use a file that's only on `(hd0)`, or use the volume label since that's already how linux finds its root.

EDIT: actually, shouldn't we just move the theme files to `(hd0,msdos2)`? I'm not sure why there's even anything GRUB-related on `(hd0)` at all.
