From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: don't use keep for hooks, so they will be spliced
Date: Wed, 26 Jul 2023 07:36:03 +0000
Message-ID: <228139.c1651142328@nixpkgs.nixlore.dev>
In-Reply-To: <228139@nixpkgs.nixlore.dev>
References: <228139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228139#issuecomment-1651142328
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addendum: the kicker starts with this commit, which isn't part of the PR I linked (but goes immediately on top of it).  This commit does not eval, but it's sort of the first milestone I've been working towards:

- https://github.com/amjoseph-nixpkgs/nixpkgs/commit/3d45166c6e46d8a3732532745b07da4d97029bc4

> keeping track of deps in eval only and writing references out when building an env

You definitely want to do this.

> I've been wanting this as well, however, a big worry is that eval time increases.

Why would it though?  The evaluator still has to instantiate all ancestral dependencies either way.  So the number of derivations instantiated is the same either way; the only difference is whether the list is passed as lines in `nix-support/propagated-build-inputs` or as a Nix list.

~It might make sense to "keep track of deps" using an attrset rather than a list though, since unioning `n`-many one-element attrsets is `O(nlog n)` (cppnix implements this by merging pre-sorted lists) but concatenating `n`-many one-element lists is `O(n^2)`.~  Nevermind.  In the truly, truly pathological case they're both `O(n^2)`.  However we can use the fact that attrsets are implemented as sorted lists (with binary search) to build better data structures; it just isn't automatic.
