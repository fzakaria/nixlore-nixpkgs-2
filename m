From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 78 fonts: Fix build after #173430 changed postFetch semantics
Date: Wed, 07 Dec 2022 09:10:57 +0000
Message-ID: <193478.c1340624181@nixpkgs.nixlore.dev>
In-Reply-To: <193478@nixpkgs.nixlore.dev>
References: <193478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193478#issuecomment-1340624181
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for starting the ball rolling on this, @chkno, and I'm sorry I didn't see it before filing #204925. I am the nixpkgs maintainer for the Ultimate Oldschool PC Font Pack, which is broken in the same way as the fonts you have fixed, and I am becoming very frustrated. I can't fix a package I feel obliged to maintain, because nobody can tell me an approved and correct way of writing font derivations that won't break whenever someone changes `fetchzip`.

There seems to be this consensus that we should be manipulating `fetchzip` to unpack and rearrange files in a single derivation, even though that's exactly what's enabled this silent breakage, and even within that decision (which I consider dubious) there's a second layer of bikeshedding about exactly how to rewrite these broken derivations. It seems self-evident to me that if we've been writing code in a certain way, and that way is vulnerable to silent breakage, then we _cease writing things that way_. Actual correct builds are pretty much Nix's whole reason to exist, and I don't understand why we're throwing that away just to save one layer of ~150 derivations.

So:

* What is the blessed way to write a font package that rearranges an archive into `$out`? I personally favour using `stdenvNoCC.mkDerivation { src = fetchzip {...} }` to get the source files, but I am open to alternative approaches so long as they are not vulnerable to silent build breakage.
* Why was the blessed way chosen, and is a defence of this decision documented anywhere?
* Alternatively, are there benchmarks indicating that this optimisation is worth jeopardising build correctness for?
* What are the blockers to getting this PR and other font fixups merged (e.g., #195031, #204734)?
