From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Tue, 12 Apr 2022 01:57:48 +0000
Message-ID: <168213.c1095815233@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1095815233
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to decide whether to add support for this (these) new platform(s) and the discuss how to and to what extent maintain the support.

Using the word "support" is really misleading here.

It's an unfortunate quirk of the English language where the same word is used to describe both (a) the burden of assisting users on a given platform and (b) merging changes which allow compilation to succeed on a platform.  I wish we had different words for these two things, all I want is the latter, so these changes don't have to be kept out of tree where they will get merge-conflicted by every treewide or typo on an adjacent line.

> Also in my mind I am increasingly hyper-aware that adding support for something is always a risk

Maybe for Darwin or something equally weird (windows?).  But I really don't see things this way for cases like mips64-linux and powerpc64el-linux where 95%+ of the changes involve adding another line to (the nixlang equivalent of) an existing "switch(architecture) { ... }" block.  The rest are one-liners or else (like #166879) fix legitimate bugs that x86_64/aarch64 were unaffected by due to a lucky quirk.

> If I recall correctly, the riscv64 support was also stuck in limbo for quite some time. I suppose mips and powerpc may also be a tougher sell / spark less interest for people

I bristle a bit at this.

I can order mips64 routers off of Amazon, today -- commercially profitable products with have multiple gigabit ethernet ports and optical fiber SFP cages, and I can put 8GB of ram into them.  Riscv64 is still a mishmash of sold-at-a-loss dev boards and all but a very few have soldered-down ram inadequate to build nixpkgs.  [The best riscv64 board](https://www.sifive.com/boards/hifive-unleashed), the one I wanted to buy, was discontinued after a run of something like 1000 units.  That was [almost four years ago](https://www.crowdsupply.com/sifive/hifive-unleashed), and commercially-available riscv64 machines are still scarce.  SiFive really wants to get out of the dev-board manufacturing business; they only do it so Debian won't delist riscv64.

I'm sure someday riscv will supplant mips.  It would've been called "MIPS VI" if not for trademarks -- Dave Patterson and his collaborators created both of them!  But people are ridiculously optimistic about how soon that's going to happen.  It's a bit silly to see mips64 "[getting osborned](https://en.wikipedia.org/wiki/Osborne_effect)" *by its own offspring!*
