From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Fri, 03 Jun 2022 17:14:19 +0000
Message-ID: <173568.c1146191155@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1146191155
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is all very unfortunate.

The non-obvious requirement here is that the module system needs to be close to as lazy as possible; otherwise some configuration logic becomes inexpressible. The `types` interface was written with this in mind. Values can only be checked at the last moment; otherwise they cause parts of their input to be evaluated too soon. In effect, this means that the checking must be driven by the merge functions.

I also would like to see a more useful `check`, but forking the `types` is not the way to achieve this. We should try to avoid burdening users with laziness trade-offs. Most will think "strict validation is good", despite the fact that the lazy choice will give the same error messages, while supporting more configuration logic than a solution which forces checks too early. Those checks would have been performed anyway.

I can't dismiss the possibility of improving the module-and-type system, but the requirements are be tight:

1. performance can't suffer
2. the module system remains as lazy as it is
3. no new types
4. `check` does something useful for non-module-system use

An avenue that's worth exploring is to make `check` return a value that validates itself as its thunks are evaluated. Something to the effect of `{ ok = isAttrs v; value = mapAttrs (k: v': ..... (elemType.check v')) v; }`. I'm afraid that performance will suffer too much though.

Perhaps another possibility is adding a new attribute to the types, specifically for strict and deep checking. This will have no use in the module system, but could be a little bit faster than using the merge functions. We'll want to make `mkOption` provide default implementations, and/or this will be a maintenance burden.

Even if improving `check` is non-trivial, this is the direction that should be taken. Adding more variations on types is not worth the complexity, especially as a solution is already available in the form of `merge`.
