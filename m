From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Sat, 08 Oct 2022 19:48:42 +0000
Message-ID: <193296.c1272386117@nixpkgs.nixlore.dev>
In-Reply-To: <193296@nixpkgs.nixlore.dev>
References: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1272386117
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not convinced of your approach of simply removing the attribute from the type check, because it might clash with future attempts to tighten the type checking of meta (e.g. using a module system).

While I agree that this feature could use more discussion about a future design, I see nothing wrong with fixing an obvious bug in the existing logic. I still do think that recursive checking should be default behaviour, and probably tied to `checkMeta` rather than being a separate option to begin with?

The thing to realise here is that setting `meta.available = anything;` is nonsensical; it gets `//` overwritten by `mkDerivation`, so the value is effectively ignored. So...
1. Type-checking a value that never sees the light of day outside of that internal check is silly.
2. If anything, there should be a warning that `meta.available` was set to anything, since doing so is ineffectual and probably a mistake. The attr's existence should probably fail a `checkMeta` check - its value doesn't even need to be typechecked to do this. This sentiment might apply to some of the other `validity` attrs as well.
3. This just ties back into the idea that the `meta = x.meta // { ... }` pattern is lazy and assigns values that one doesn't even intend to set - we're just lucky that they usually get ignored/overwritten

> I think that creating a custom helper function that recursively checks all available attributes of a derivation would be the cleanest solution. builtins.genericClosure is pretty efficient because the code walking the tree and checking for cycles is written in C++ (people have already build the same thing in Nix, and it was both ugly and slow). As a bonus, that solution would make the checkMetaRecursively option obsolete (I generally consider less options and thus less complexity as a win).

We should probably put together some comprehensive benchmarks!
