From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: Add mirroredBoots
Date: Sat, 05 Apr 2025 01:15:48 +0000
Message-ID: <246897.c2780096525@nixpkgs.nixlore.dev>
In-Reply-To: <246897@nixpkgs.nixlore.dev>
References: <246897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246897#issuecomment-2780096525
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is actually security critical. `sd-boot` will only update the random seed on the ESP that it's booting. If we then boot a different ESP that hasn't had its random seed updated, then we're reusing an old seed on a new boot, which is _**very bad practice**_.

@ElvishJerricco Is this really a security problem?

* If you don't trust the old seed today, why would you have trusted it yesterday? The same problem exists for restoring a VM to a previous snapshot, which is something people do all the time.
* This only matters when your main disk (the one that the mainboard picks first) fails, and you switch to the older one. Which should be very rare (e.g. on hardware failure).
* The seed is stll mixed with all other hardware entropy sources in the kernel.
* If you just use GRUB instead of systemd-boot (so that you can use the existing `mirroredBoots`) the same problem exists.

So implementing `mirroredBoots` for systemd-boot, and tolerating that in rare cases the seed switches to an older version, should still be more secure in terms of kernel entropy than using GRUB instead, which we have to do today. So it would be a slight security _improvement_ over the current state.
