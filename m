From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] installer: split sd cards -> base for bespoke sd images
Date: Fri, 28 May 2021 22:29:31 +0000
Message-ID: <110827.c850704430@nixpkgs.nixlore.dev>
In-Reply-To: <110827@nixpkgs.nixlore.dev>
References: <110827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110827#issuecomment-850704430
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blaggacao

Sorry for the necrobump. Someone pointed me to this topic elsewhere, which prompted me to read this whole thread. I saw this bit:

> On the discourse thread, some people raised that this is avery valid use case. I doubt it in a way, omce you ever tried tu build something on the pi (takes days and usually hangs). I think this split will allow for a better re-assessment some poimt in the future.

Yeah I'm one of the people who said that. I was thinking about why your experience of building on rpi is described is so different from mine when I realized: I use aarch64-linux on a Raspberry Pi 4. There's official binary cache for aarch64-linux.

This means that most of the time taken to rebuild the system is to *download* the packages, not *build* them. If I need to cross-compile an image, I need to build everything, which takes hours on my laptop (yes I've tried) for the first time, and then hours whenever there's a major update. But since the native stuff is all on cache.nixos.org, rebuilding on an rpi takes a negligible amount of time compared to me testing things out and debugging stuff. Not to mention avoiding the pain of needing to physically move the SD card around to write new images.

(If I remember right, there's an unofficial 32-bit ARM binary cache, but I couldn't remember the details.)

So I hope that when it comes to see whether the installer targets should stay or should leave, the fact that you just simply don't have to build that much stuff when there's binary cache available is taken into consideration.

Or I could have horribly misunderstood what this means, in which case I'm happy to be corrected or even ignored.
