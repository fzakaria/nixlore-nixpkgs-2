From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] mirroredBoots with / on tmpfs build error: Failed to get blkid info (returned 512) for / on tmpfs at /nix/store/<hash>-install-grub.pl line 202
Date: Wed, 14 Jun 2023 05:32:01 +0000
Message-ID: <130125.c1590495866@nixpkgs.nixlore.dev>
In-Reply-To: <130125@nixpkgs.nixlore.dev>
References: <130125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130125#issuecomment-1590495866
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So right, in your config you should not have `boot.loader.device` specified. mirroredBoots sort of makes that unnessecary. My suspicion is that it is trying to install in /boot1 and /boot2 because of mirroredBoots, and then also install in /boot dur to the extra `device=`, and since /boot is tmpfs, that breaks.

Oh man, you're exactly right.  I commented out `boot.loader.grub.device` and it built perfectly with no errors.  Phew, thank you!  It's taken two years to solve this one, and solution was so simple.  Much appreciated!
