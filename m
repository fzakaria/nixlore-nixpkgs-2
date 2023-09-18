From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20230809 -> unstable-2023-09-16
Date: Mon, 18 Sep 2023 13:31:11 +0000
Message-ID: <255869.c1723415917@nixpkgs.nixlore.dev>
In-Reply-To: <255869@nixpkgs.nixlore.dev>
References: <255869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255869#issuecomment-1723415917
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It was coordinated on Matrix, as it included a security hotfix for then-just-announced [AMD "Inception" vulnerability](https://www.tomshardware.com/news/amd-inception-vulnerability-affects-zen-3-and-4), which is also why we can't go back to the latest tag easily.

OK, fair enough. Good that you mention that, I was just about to go prepare a revert to latest tag. But in this case, presumably, the only way on this is forward.

> Given you're the first person to report this in over a month of this version being in nixpkgs, I'm generally inclined to think that this is not a widespread issue, which is also why I asked you for additional details - it's very possible we're dealing with a kernel regression of some sort and not a firmware problem if it only manifested now.

Hoping you're right. It did manifest for me on `linux 6.5.2` with the very common AsRock Challenger 6700XT. On my other machine with a slightly lagging bcachfs kernel and an XFX 319 6700XT, it did not manifest, but I don't remember if I actually tried it with this firmware.

> The offending change has been removed from nixos-hardware, so it's no longer an immediate issue. Other things that may be checking the linux-firmware version may still be affected though. I will not insist on the change.

OK, then I'd rather ship like this, because if we're shipping an unstable version for security reasons, it should be designated as such. If a downstream tool made for introspecting an implementation detail can't handle an unstable version, the downstream tool should change, since the format of version strings has never been promised by nixpkgs. Shipping an unstable version has always been in the cards with linux-firmware, and I remember multiple occasions over the last few years where we did so.
