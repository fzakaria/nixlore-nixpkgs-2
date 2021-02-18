From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please don't force push to haskell-updates
Date: Thu, 18 Feb 2021 17:50:22 +0000
Message-ID: <113374.c781524031@nixpkgs.nixlore.dev>
In-Reply-To: <113374@nixpkgs.nixlore.dev>
References: <113374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113374#issuecomment-781524031
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@poscat0x04 I don't think this is to avoid __merge__ commits.

> we have so many automatic commits to the branch

@peti  talks about all commits, not just merge commits. Point is to squash some commits etc.

I also think your suggestion would not help because if you base your branch on a `haskell-updates` and then the commits from haskell-updates would change __which has to happen during rebase of haskell-updates onto master__ you would still have the same conflicts. These github options as well as `--rebase` and `--ff-only` flags really work only when the target branch doesn't change underneath you. The problem is that `haskell-updates` __must change__ - it must be rebased so it could be merged to master. As far as I know there is no way around this.

The only solution that would prevent these types of conflicts would IMO be to stop rebasing `haskell-updates` which means one of

a. [never merge](https://imgs.xkcd.com/comics/haskell_2x.png) haskell-updates to master
b. merge `haskell-updates` as `--no-ff`, do the mess in `master` (merge commit jazz), never ever update `haskell-updates` themselves and then burn out as the number of conflicts with each `--no-ff` merge is increasing.
c. ditch whole `haskell-updates` and merge everything to master to avoid these 3 branch synchronization issues.
d. swich nixpkgs to darcs


Unless I'm missing something (which is possible) I think the current flow is about as sensible as it can be.

What I would recommend is that in case you hit this issue you just force pull haskell-updates, merge haskell-updates to your branch wiith and do `git diff --name-only --diff-filter=U | xargs git checkout --theirs` and then rebase it. That limits the conflicts resolutions to exactly 1 which you can script your way away from using the line above.
