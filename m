From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: Add postTransform
Date: Mon, 08 Jun 2026 23:40:36 +0000
Message-ID: <163601.c4654533162@nixpkgs.nixlore.dev>
In-Reply-To: <163601@nixpkgs.nixlore.dev>
References: <163601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163601#issuecomment-4654533162
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While experimenting with adding type-merging support to `postTransform`, I've come to the conclusion that the above proof-of-concept can't really be improved into a general solution within the current type-merging API.

The fundamental problem is symmetry. Type merging is directional (`t1.typeMerge t2.functor`), and a wrapper type only has control when it happens to be on the side whose `typeMerge` implementation is invoked. Making `(postTransform f T).typeMerge T.functor` work is relatively straightforward; making `T.typeMerge (postTransform f T).functor` behave identically is much harder without teaching arbitrary `typeMerge` implementations about `postTransform`.

While investigating this, I noticed that this is very similar to the long-standing issue with `lib.types.addCheck` losing its additional check when types are reconstructed during type merging (#396021). In both cases, we are not really trying to define a new type constructor; we're trying to decorate an existing type with additional behaviour and have that decoration survive reconstruction.

This makes me wonder whether `postTransform` should be a dedicated wrapper type at all. Conceptually it seems closer to an `addCheck`-style combinator that augments an existing type than to a distinct type constructor in its own right.

More generally, both problems appear to stem from the same limitation: type merging reconstructs types from their functor representation, but there is currently no first-class notion of a type extension/decorator that survives that reconstruction. My impression is that the extensible types work in #447536 is aimed directly at that problem. If we can land something like that, it seems plausible that both `addCheck` and `postTransform`'s type-merging issues could be solved by the same underlying mechanism, rather than by adding special handling for individual wrappers.
