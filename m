From: "Frenzie" <Frenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Mon, 27 Jun 2022 06:02:09 +0000
Message-ID: <178557.c1166907337@nixpkgs.nixlore.dev>
In-Reply-To: <178557@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557#issuecomment-1166907337
X-GitHub-Login: Frenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for clarifying. Does this statement apply to ereader builds as well? Because those are the ones that really matter. Being able to nix build pkgsCross.arm32-linux.koreader.kindle and rsync it to my device is a goal.

If `pkgsCross.arm32-linux.koreader.kindle` truly means Kindle and not generic ARM, sure. However, then the thing you said about "support blowback" applies. We have put a lot of time and effort into https://github.com/koreader/koxtoolchain and without that you might very well see all manner of mystery issues, which wouldn't be the case on any kind of halfway regular Linux system. "full-fledged arm-linux-gnueabi machines -- Linux, glibc, and all" describes a fairy tale utopia, or at least it sounds to me like it implies that when you have those things available they aren't horribly broken in all manner of fun ways that you'd never see on a proper Linux system.

To some extent that even applies to OpenWrt (I guess you wouldn't like [its homepage](https://openwrt.org/)), but there saying it's a full-fledged Linux is a lot more accurate because it's actually *trying* to be fairly generic, normal, and proper. It's not largely broken outside of the very few specific use cases that matter to the manufacturer. Use whichever word you like, but you have to approach it as if it were an embedded system, hic sunt dracones. If you approach it as if it were a regular Linux system since it looks like one you'll burn your hand.

All that being said, if it doesn't blow up within the first few minutes it's probably sufficiently usable. Just don't count on some weird segfault not being the fault of the system's alleged glibc or some hilariously broken kernel module. ;-) (Kindle actually has a fairly decent kernel compared to most of these embedded devices, but to compensate for that they have an extremely untrustworthy FUSE mount.)

> Also, curious, what is different about MuPDF? Koreader seems to backport a huge amount of material to mupdf-1.13.0; did something awful happen in the following release?

Yes, it changed everything about the API so that it'd be easier to maintain going forward. Porting that over constitutes an effort no one has found or made the time for.

> This is slightly funny since I don't run NixOS and am frequently told that my workstation isn't a "desktop" because it omits certain software ;) But I guess all terminology is loaded in some way.

But does the concept make sense to you? ;-)
