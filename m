From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Sun, 31 Jul 2022 11:54:32 +0000
Message-ID: <170215.c1200409639@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1200409639
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll try it out as soon as my current upgrade build job finishes.

Thanks, I appreciate this -- there are not a whole lot of nixpkgs people with this hardware, so even a quick "`nix-shell -p hello --run hello` didn't segfault" would help.

> @tlaurion coreboot on the Talos II? I must have totally missed that … I'll look it up :)

https://blog.3mdeb.com/2020/2020-12-31-coreboot_for_power/

They had this totally hilarious roast of the highly-questionable quality of some of the IBM code they rewrote, but I can't seem to find it anywhere.  It was really funny.

A lot of the hostboot/skiboot source code seems to have been generated from the hardware schematics by some tool that walks the cell hierarchy (this is not unusual).
 
> @amjoseph-nixpkgs Do you have the expression for the SPI image posted somewhere?

Give me a few days to clean it up; yes, I will definitely be posting it -- everything up to userspace `PID=1` (you can use `init=/bin/sh` instead).  It turned out really slick, a great example of what can be done with nix and nixpkgs.

> As for browsers, firefox used to build fine with LTO disabled

But no Javascript JIT, right?  The ModernWeb is kinda painful with interpreted javascript, unfortunately :frowning_face:.

> qtwebengine builds with a certain patch set (which I think I grabbed from Gentoo, I don't remember very well), so maybe chromium will too?

Yes, I had my eye on that, as well as Raptor Computing's patches to chromium and ungoogled-chromium.  But I'm not sure if packaging those would be acceptable to nixpkgs.  If it is I would certainly write a nice clean expression for those.  But the patches are maintained out-of-tree, due to what appears to be some kind of corporate-political situation (links: [`chromium`](https://groups.google.com/a/chromium.org/g/chromium-dev/c/z5qbhoV-fNU/m/jPt1PY_MAgAJ), [`ring`](https://github.com/briansmith/ring/pull/1057)).  Both the Chromium and Ring patches have been ignored for over two years now without upstream review.  But I guess technically the same is true of the ungoogled-chromium patchset.
