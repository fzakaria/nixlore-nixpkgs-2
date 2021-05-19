From: "lonetech" <lonetech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2 blkdeactivate shell script has incorrect hardcoded paths
Date: Wed, 19 May 2021 15:17:39 +0000
Message-ID: <123639.c844205896@nixpkgs.nixlore.dev>
In-Reply-To: <123639@nixpkgs.nixlore.dev>
References: <123639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123639#issuecomment-844205896
X-GitHub-Login: lonetech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing the purpose of the hardcoded paths is to avoid searching drives it may have already deactivated. Some of them are tested for and optional, including mdadm, vdo, multipathd and lvm. Perhaps they could check the path or use /run/current-system/sw/bin?

mountpoint, umount, findmnt, lsblk and sort aren't tested for. Are those acceptable as dependencies? They appear to be in util-linux and coreutils. 

I am unfamiliar with the intricacies of how a weak dependency or alternatives could be handled in Nix, and not sure when it's critical that this script in particular not use the search path.
