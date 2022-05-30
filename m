From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: rename examples.nix to all.nix, include alias
Date: Mon, 30 May 2022 18:33:12 +0000
Message-ID: <175341.c1141404054@nixpkgs.nixlore.dev>
In-Reply-To: <175341@nixpkgs.nixlore.dev>
References: <175341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175341#issuecomment-1141404054
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything that `parse.nix` will parse is fair game.

To clarify, for those following along: `parse.nix`'s `mkSystemFromString` accepts the "multiarch" platform tuples you're used to seeing from GCC and autoconf, like `x86_64-unknown-linux-gnuabix32` (but with very-forgiving parsing, probably loose enough to accept nix's 2-tuples as well).

> I don't like renaming it, because they really _are_ just examples.

I don't like the fact that `pkgsCross` has turned `lib/systems/examples.nix` into a new platform taxonomy either.  It drives me crazy how many projects invent their own platform taxonomies, and how many Rosetta Stones we need because of this.

Instead of this PR, I would be happy to see us migrate towards forcing `pkgsCross` to use standard tuples, in steps, no more than one per biannual release:

1. Emit a `trace` warning when people use `pkgsCross.foo` where `mkSystemFromString` rejects `foo` or else returns something not equal to `(import examples.nix).foo`
2. `throw` when the above happens
3. Drop the code that checks `examples.nix` when resolving `pkgsCross.foo`

@Ericson2314, would you support such an effort, including acting as shepherd for an RFC if one is deemed necessary?  I would prefer that instead of this PR.  But the current ambiguity is much worse than either of those solutions.

I've marked this as draft so nobody merges it before we hear back from you.
