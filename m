From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Sun, 22 Oct 2023 11:56:14 +0000
Message-ID: <252057.c1774073991@nixpkgs.nixlore.dev>
In-Reply-To: <252057@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#issuecomment-1774073991
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > While CI could just fetch from the unstable channel directly, this would make CI impure, giving potentially different results at different times for the same revision since the channel could be updated at any time.
> 
> To me using the channels sounds OK.

The problem with that is that CI is no longer deterministic!

So you and I could run the same CI, at the same git checkout, and get different results.  Tracking down why is a nightmare!  Or you and OfBorg.  It's really crucial that developers can reproduce the exact build that OfBorg performs, and always get the exact same result.  They should be able to do this using only `nix`, the `nixpkgs` repo, and FODs whose hashes are in the repo.

I'm totally sympathetic to the "commit noise" problem.  **For the record, my original suggestion was to update the pointer only when staging is merged into master, as part of that merge** since those are the mass-rebuild landings.  They're also semi-manual and infrequent (rarely more than twice a month).  You could even include the channel-bump change as part of the merge commit for zero commit noise.

Somewhere along the way my suggestion appears to have morphed into a grander scheme to have nixpkgs' git repo track channels.nixos.org, which is a nifty feature but not without downsides.

Anyways.
