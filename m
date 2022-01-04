From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 19:31:09 +0000
Message-ID: <153386.c1005110355@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1005110355
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In summary:

This PR provides a major win for users who want to use `fetchFromGitHub`. They don't have to worry about stale sha256s, at the cost of assumptions around the src name always being "source" (less then 1% of nixpkgs packages). 

For nix channel users, this change will likely be transparent, as they will not likely need to download any sources.

For out-of-tree code. They will just have a duplicated nix store path, until the old one gets cleaned up. If they have `auto-optimise-store = true`, then the depulicated store path should be able to be hardlinked exactly to the old one.

For the nix cache, this should be a noop as nar hashes will match. So it should dedup completely.

Strain on nixos infra is little more than the status quo. ~17-19k new FOD store paths will be created for builds as part of a staging cycle, and is a one time cost.

Normalization of how FODs are handled should probably be done in a more disciplined way, transparent to the nix language. 

There's no current standard around how FODs are handled, the fact that we have packed (tarballs) and unpacked (directories) FODs highlights this point. I'm also not aware of a roadmap determining where we are going specifically for FODs.

 At the very least, adding this change doesn't make the road to normalized FOD any more painful. If we did FOD name normalization at the nixpkgs level, then we would need to recompute ~70k sha256s for packed FODs; not to mention this would also likely break all out-of-tree code. If we did FOD normalization at the nix tooling level, then the whole argument is irrelevant, as it's now an implementation detail.
