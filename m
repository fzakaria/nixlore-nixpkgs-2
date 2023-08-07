From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Mon, 07 Aug 2023 12:16:32 +0000
Message-ID: <247490.c1667746813@nixpkgs.nixlore.dev>
In-Reply-To: <247490@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#issuecomment-1667746813
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lib.systems.examples` is intended as a way to use a platform abstract from the magic incantation required to assemble nixpkgs targeting it. I

Yes, and people are already using that incantation, via `pkgsCross`.  Even nixpkgs itself uses `pkgsCross.arm-embedded` in `arm-trusted-firmware`.  Did you test that?  Did you test anything other than `stdenv`?

> Taking vendor toolchains as a source of truth seems like a bad idea, since they are kind of bad at picking a sensible triple.

We already picked the triple for `arm-embedded`, a long time ago.  This is about stability.  Also since this is a breaking change why doesn't this PR update the release notes?  What is the benefit of this breaking change?  Why is that benefit worth the cost?

> we are within our rights to establish our own canonicality

Then why not change *all* triples to be canonical?  Including `x86_64-linux-gnu`, which we currently use and which is not canonical.

Come on, this PR is ridiculous, you make it out to be about getting rid of the noncanonical triples but *it doesn't do that*.  What it really does is **paper over the flaws** in our triple parser, by sweeping a few (but not all) of the cases where it is broken under the rug.  That's poor engineering and not something to be proud of.  We should fix the bugs in the triple parser rather than cause random downstream breakage simply to evade those bugs.
