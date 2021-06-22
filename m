From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Tue, 22 Jun 2021 12:33:26 +0000
Message-ID: <127438.c865943968@nixpkgs.nixlore.dev>
In-Reply-To: <127438@nixpkgs.nixlore.dev>
References: <127438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127438#issuecomment-865943968
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partial updates via hackage2nix won't work at all, unfortunately. Because running `regenerate-hackage-packages.sh` will revert the changes, *unless* `all-cabal-hashes` is updated as well. Thus updating only certain packages is only really possible via overriding at the moment.

I have been toying with a script to freeze the version bounds from hackage at a certain point in time which we would allow us to:

* Update `all-cabal-hashes` as we please
* Update certain packages beyond the freeze
* Update all of hackage by just deleting and regenerating the freeze

This would especially be great for the stable branch, so my proposal would be to experiment with that there first. (Also I'll have to find the time to actually do it).
