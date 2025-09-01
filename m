From: "psionic-k" <psionic-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: config.zswap
Date: Mon, 01 Sep 2025 06:38:11 +0000
Message-ID: <119244.c3241039873@nixpkgs.nixlore.dev>
In-Reply-To: <119244@nixpkgs.nixlore.dev>
References: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-3241039873
X-GitHub-Login: psionic-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All I can say is that having a parameter called `zramSwap` that is all about zram and not about zswap is kind of misleading.  I'm just going to state this with blind confidence to hopefully get it wrong again in order to illustrate that there seems to be two things we're talking about with a blurry set of named options that only apply to just one thing.

It would seem that zram is subtype of zswap, but no.  zram supports a lot of options that zswap does not, such as recompression.  While zram in NixOS has a backing device option, configuring this to write idle pages to the backing device is a bit mysterious and has lead me to several OOMs while attempting to verify that I have a working setup (I do not).

Most of the strangeness can probably be traced back to the kernel.  At first glance, I just assumed that compressed pages would be swapped to disk in their compressed form.  Everything I can read (and I hope it's just wrong) indicates that the pages are first decompressed and then swapped.  This stuff is not incredibly new, but seems to have gotten stuck in development limbo at the kernel level.

I really don't want to be dramatic, but to anyone considering changes, I would set my expectations to "this is catastrophically ambiguous for users" so that the extreme changes and depredations that are necessary can proceed.
