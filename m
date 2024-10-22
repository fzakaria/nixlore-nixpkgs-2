From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 22 Oct 2024 13:21:03 +0000
Message-ID: <216245.c2429272435@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2429272435
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the novice question,
> 
> How can I try out the service without changing inputs.nixpkgs.url to github:fufexan/howdy?
> 
> I attempted adding the fork as an additional input, importing the relevant services, and setting overlays for the packages, but haven't had success.
> 
> Thanks in advance!

This is how I would go about with more complex PRs like this:

0. (Assuming your flake is in `~/flake` and you are currently in `~`)
1. Have a local Nixpkgs clone: `gh repo clone NixOS/nixpkgs`
2. Make sure it's up-to-date: `git fetch --all`
3. Checkout this PR: `gh pr checkout 216245`
4. Rebase the commits of this PR onto your desired branch: `git rebase --onto 4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0 HEAD~4`
	- 4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0 is the revision of nixos-unstable at the time of writing
	- `HEAD~4` selects the commit before the 4th newest commit as the old base
	- Replace 4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0 with your desired revision of Nixpkgs.
5. Finally, go into your NixOS flake (`cd ~/flake`) and temporarily override Nixpkgs: `nix flake lock --override-input nixpkgs ~/nixpkgs`
6. Configure the module in your system
7. Rebuild and Switch!

Edit: To revert this, just restore your flake.lock to its state in the Git index (i.e. `git restore -WS flake.lock`, This removes all local changes in that file, so run this with care) and remove the configuration
