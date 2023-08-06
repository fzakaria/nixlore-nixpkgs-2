From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Sun, 06 Aug 2023 09:22:14 +0000
Message-ID: <247401.c1666788150@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1666788150
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CVE-2023-25139: I re-checked that this had been fixed in glibc-2.37-4 and we had -8 already on 23.05 and later.

Yep, also checked yesterday that this is already applied. Got a bit of a shock before because I thought I've missed a critical rated CVE in glibc for half a year first ;-)

> So until this PR we mistakenly built glibc without fortification, if I look right?

So upstream commit 64d9580cdf7e417170abbef0327e04b29712e949 basically adds required compiler flags into `fortify-source` (from `config.make.in`) and then it's decided whether or not to add these to the `cflags` when building a given subdir (because certain early components cannot be fortified). Then, there are a few follow-up commits that fix certain subsystems to work with fortify_source (e.g. f8f9a272573a4074c5b13ec69522945695d5d3f2).

E.g. `nscd` was already built with FORTIFY_SOURCE, but only because it used to be hard-coded (upstream commit 5b61880ba3a0367f8969e028cb2cfe80d6eda8ab).

So unless I missed something, you're right @vcunat.

Because of the fixups following the introduction of `--enable-fortify-source`, I'm somewhat hesitant to actually add this to the existing 2.37 on 23.05.

cc @fpletz who originally added this note 3ba99f83a7acd8644880b62aea5e3b31e1f1b57a. I know that you did this is quite a few years back, but any chance you still remember the details? AFAIU the autodetection in this commit only affects `stackprotector`, but I may be wrong.

cc @amjoseph-nixpkgs @trofi just in case you have time, would you mind looking at this? Perhaps I missed somethign and you seem to be more experienced with libc %)
