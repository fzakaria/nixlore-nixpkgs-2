From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Wed, 24 Aug 2022 00:17:05 +0000
Message-ID: <188035.c1225015496@nixpkgs.nixlore.dev>
In-Reply-To: <188035@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#issuecomment-1225015496
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But what would be recommend for projects using go.mod? From an end user perspective buildGoModule does not require to generate a lock file and is well tested. gomod2nix on the other side requires you to run an extra tool to generate a lock file, is not well tested (yet), has more potential for bugs by parsing and fully understanding go.mod and has the overhead of more derivations.

`buildGoModule` is fundamentally broken in various ways.
- It relies on Go to have a stable output of the vendor directory, something that isn't guaranteed and have at times been broken by upstream changes.
This has been a problem for me in private build infrastructures that don't use the official binary cache where this issues surface much quicker.
- It's also a massive hack on fixed output derivations and I would argue that it should have never been merged into nixpkgs (same goes for the equivalent Rust builders).
- Another aspect to consider (and for someone who spends most of his time where internet connectivity is both slow and expensive this really is a massive downside, I have personally lost in the order of hundreds of euros/dollars because of this inefficiency), it redownloads the _entire_ dependency graph for every little package change and doesn't have any sharing between derivations.

Yes, the UX of codegen kinda sucks, but my experience have shown that codegen is the lesser of two evils when the upstream lock formats aren't directly usable from Nix.

> With this we would have the 4th way to package go programs. I assume vgo2nix would now be completely deprecated and should no longer be used. buildGoPackage is only used for programs that are not (yet) using go mod.
> ...
> I am not really convinced because I fail to see the advantaged for end users which do not value the idealistic advantages of gomod2nix.

Killing off vgo2nix should be a quick ordeal as it should be a mostly trivial migration, so we'll (almost) immediately have one less method.
Additionally I'm hoping that we can kill off `buildGoModule` within a few release cycles and stop recommending it.

Related issue (that is part of the motivation behind yet another tool): https://github.com/NixOS/nix/issues/2270.
