From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] mirroredBoots with / on tmpfs build error: Failed to get blkid info (returned 512) for / on tmpfs at /nix/store/<hash>-install-grub.pl line 202
Date: Wed, 14 Jun 2023 04:28:13 +0000
Message-ID: <130125.c1590447528@nixpkgs.nixlore.dev>
In-Reply-To: <130125@nixpkgs.nixlore.dev>
References: <130125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130125#issuecomment-1590447528
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mirroredBoots works with any number of devices. In the case of my config above, I just wanted to move the boot folder, and the mirroredBoots trick is cheaper than a bind mount.

So right, in your config you should not have `boot.loader.device` specified. mirroredBoots sort of makes that unnessecary. My suspicion is that it is trying to install in /boot1 and /boot2 because of mirroredBoots, and then also install in /boot dur to the extra `device=`, and since /boot is tmpfs, that breaks.
