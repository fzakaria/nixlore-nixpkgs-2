From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Mon, 27 Jun 2022 22:15:32 +0000
Message-ID: <178557.c1167973056@nixpkgs.nixlore.dev>
In-Reply-To: <178557@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557#issuecomment-1167973056
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Frenzie, thank you for patiently explaining so many things to me in this thread.  You've been very generous with your time.

I've been thinking a lot about this PR.  I still think that nixpkgs' amazing support for cross-compilation would make koreader's build process much simpler and more maintainable.  I do a lot of cross-compilation and it's very hard to go back.  However I'm no longer think it's a good idea to build the ereader/device builds of koreader from an expression kept in the nixpkgs repo.  With very few exceptions, nixpkgs doesn't keep old versions of things around for very long.  That policy simply doesn't work for things like koreader that have to deal with manufacturer-supplied kernels and userspaces.

I'm starting to think that the `patchelf`-based koreader expression is in nixpkgs not because people want to build koreader using the nixpkgs libraries, but rather because there happen to be a bunch of people who use NixOS who want to be able to conveniently use the X11 koreader to develop lua scripts for their ereaders.  I'll try to be more aware of these "`patchelfpkgs`" expressions which are in nixpkgs mainly because NixOS doesn't have its own repo, and resist the urge to make them build from source.


> We have put a lot of time and effort into https://github.com/koreader/koxtoolchain and without that

There's a similar situation with another piece of software which I am very fond of, coreboot.  Curiously, [coreboot's version-pinned toolchain](https://github.com/NixOS/nixpkgs/blob/89e1ee9fb35b69b141f5d2381fe158e38c2167f2/pkgs/development/tools/misc/coreboot-toolchain/default.nix) is in nixpkgs, but coreboot itself isn't.


> But does the concept make sense to you? ;-)

Yes, absolutely.  Chromium and firefox both vendor enormous quantities of libraries (probably more than koreader does) but only use them if the linker can't find a corresponding system library.  For situations where automatic detection is inappropriate I belive the manual option is `--with-system-libfoo`.
