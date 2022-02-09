From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 09 Feb 2022 15:45:51 +0000
Message-ID: <119942.c1033902437@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1033902437
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I think you're overestimating the complexity of this PR. It just adds a parameter, in a backwards compatible manner.
The implementation looks complicated, but that's only because I've inlined some code for performance.
The overriding logic and the derivation logic can be split, but I haven't done so (yet?) to avoid touching more lines than necessary.

> it doesn't help them decide whether to use .override, .overrideAttrs, .public.override* etc

There's no such thing as `.public.override`.  `public` is just the return value of `mkDerivation`. `public` is only relevant for _defining_ `passthru` packages anyway. It does not exist outside of `finalAttrs`.

I don't see how any code could help someone decide which function's arguments to override. What this code does do, is make the overriding mechanism more powerful, so new code can do more without having to introduce more overridable functions. It allows the number of choices to be kept low.

> This does not improve discoverability

Sure that would be nice, but it is in no way a requirement for this PR to be an improvement. We can all think of many problems this PR does not solve and that's fine, because the future doesn't end after this PR.

>  or usability of Nixpkgs

It does allow solving the usability problem that is `rec` in `mkDerivation`, which is not an overriding mechanism despite the presence of an overriding mechanism, which is confusing.

> I'm really only on board with switching to something 

I'm also on board with those ideas, but those are rewrites instead of incremental improvements that have a positive effect today.

> like the NixOS module system

Haskell.nix does this, only for Haskell packages and it is slow.

> [or] (e.g. [Nix modules](https://gist.github.com/edolstra/29ce9d8ea399b703a7023073b0dbc00d)

Those are not available and they don't solve the problem of needing overrides before/after each function that transforms the package attrs. If they do, that amounts to a Nixpkgs rewrite.

> or the Nickel contracts

Similar to Nix modules, but with the added cost of migrating to a different language, or making it compatible with Nix. Last time I checked, Nix compatibility wasn't an explicit goal.

> because that's discoverable

That's neat, but not a requirement for this incremental improvement.

> and has a consistent override mechanism.

As does this.

> since this PR proposes a pretty big change in how we write packages

It's a _small_ change in how we _can choose_ to write packages.

I don't look forward to working on an RFC that seems unlikely to bring substantial improvements to a PR you disagree with. I hope I'm seeing this wrong. You may be able to convince me.
