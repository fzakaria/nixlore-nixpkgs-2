From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell infrastructure: moving forward without peti
Date: Thu, 29 Apr 2021 12:36:46 +0000
Message-ID: <121140.c829202276@nixpkgs.nixlore.dev>
In-Reply-To: <121140@nixpkgs.nixlore.dev>
References: <121140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121140#issuecomment-829202276
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure who to continue to ask about this though.

Hydra role stuff is documented [here](https://github.com/NixOS/nixos-org-configurations/wiki/Hydra-Accounts#contributor-types-and-their-roles) (a bit hidden tbh), I think the best person to talk to is @grahamc.

> I think since cabal2nix belongs to the nix org, we already have commit rights there.

No, the commit access is broken up into several teams and nixpkgs and cabal2nix are separate teams (if at all).

> I think the most annoying thing about haskellPackages is that as the one doing the merge you have to arbitrarily judge which packages matter and which don‘t. I want this process to become easier.

I think we need to formalize this process: I think we need to a) compile a list of important™ `haskellPackages` and b) if possible add basic tests for them (via `pkgs/tests`). Ideally this would be a single nix file the merge manager would run to have a sanity check on the state of `haskell-updates`. I have been meaning to work towards such a thing for a while and could commit myself to implementing that.

> One idea for load balancing: What do you think about aiming for a merge about every 2 weeks and cycling through the merge-manager? I think I might commit to doing this every 6 weeks.

I think rotating the responsibility is a great idea and I'd be up for that as well.

Concerning the frequency: I think we need to consider if this works well with us tracking the nightly solver (I don't have any opinion on this tbh). If we reduce the frequency of the merge we need to consider merging fixups into master. Maybe we could add an additional configuration.nix file which allows usage of `markUnbroken` and such, so we don't have to regenerate the package set every time. This file would then be cleaned up again as part of every merge.
