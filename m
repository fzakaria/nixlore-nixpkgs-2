From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't include drvs in disallowedRefs as build-time deps.
Date: Wed, 01 Feb 2023 19:34:08 +0000
Message-ID: <211783.c1412614221@nixpkgs.nixlore.dev>
In-Reply-To: <211783@nixpkgs.nixlore.dev>
References: <211783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211783#issuecomment-1412614221
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * Finally after more Nix and NixOS releases, change the default of `derivationSemantics` to `1`, so that the new semantics are the default
> 
> No, that's an unnecessary breaking change. `stdenv.mkDerivation` hides this from users, so there's virtually nothing to be gained from this break, yet we lose the ability to import ancient nixpkgs, which is one of our unique selling points.

Fair enough. Instead then (and I think that's what you're implying), the default should be changed for just `stdenv.mkDerivation` so that most people have the benefits of the new semantics.

---

I think we should rethink this policy though, because not ever being able to deprecate old features really locks us in, requiring maintenance on code that may be only very rarely needed.

What if instead we were to not only specify a minimum support Nix version for nixpkgs (backwards compat), but also a maximum (forwards compat, perhaps with a date). Nixpkgs CI should make sure that it works with the minimum supported Nix version, and Nix CI should make sure it works with the earliest nixpkgs that supports its own version. This could be something like supporting Nix versions released around a NixOS release ± 5 years.

This does mean that we can't import arbitrary old nixpkgs versions anymore (there should be a check warning/erroring for that in nixpkgs), essentially limiting the time range of nixpkgs versions in a single Nix evaluation. But with a good error message we can present some workarounds:
- Use an older Nix version, suggesting one that works (only works if you don't need to evaluate any super modern nixpkgs)
- Show the semantic changes that happened between the newest supported version and the version you have, users can copy the expressions and update them according to those semantics if needed

This also very much relates to https://github.com/NixOS/rfcs/pull/137, I'm abusing this issue as a scratch pad at this point :sweat_smile:
