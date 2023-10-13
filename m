From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A strategy for evolving the `pkgs/by-name` CI checks
Date: Fri, 13 Oct 2023 01:02:10 +0000
Message-ID: <256788.c1760610982@nixpkgs.nixlore.dev>
In-Reply-To: <256788@nixpkgs.nixlore.dev>
References: <256788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256788#issuecomment-1760610982
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't really work how I imagined it after all, because after testing this in a separate repo I discovered that it's impossible to re-trigger workflows for older PR's with an updated workflow file, GitHub always uses the same workflow file. So all of these "change the workflow file to run the tool twice" don't really work.

Instead my new plan is to:
- Pin the CI tooling to a channel release in the base branch
- Update the workflow to call the pinned tooling from the base branch (this workflow hopefully never needs to be updated again..)
- Whenever it's time to use a new stricter tool, update the pin and fix the base branch in a single PR
- When the pinned version in the base branch updates, automatically re-trigger the `pkgs/by-name` check for all open PRs that change `pkgs/top-level/all-packages.nix` or `pkgs/by-name`.

This means that updates to `nixpkgs-check-by-name` do not automatically end up being used by CI. Instead the pinned version in the base branch determines the version, and that can only update once the tooling is built by a channel.
