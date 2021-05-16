From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] haskell: update package set
Date: Sun, 16 May 2021 05:29:50 +0000
Message-ID: <122719.c841770590@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-841770590
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann 

> I don't like the idea of rushing this just to have a clean jobset. There is some nuance to these failures, for example a lot of the aarch64-linux failures can be remedied by disabling tests, many darwin builds are fixed by adding the necessary frameworks manually (seems like cabal2nix can't really figure out apple sdk frameworks?). Also some failures are clearly upstream bugs we should at least report, so we can get the additional platform support.
>
> Adding them to unsupported-platforms in some automated fashion would have an out of sight out of mind effect I don't really like. Instead I'd propose to only do this after branch off in a PR targeting the release branch, so the 21.05 package set is cleaned up without influencing our overview of the unstable one.

It sounds reasonable to do this after the branch off.  I won't mark any unsupported platforms in this PR.

(edit: I did end up marking ghcHEAD as broken on aarch64 in d1de348, since that did seem like an actual build failure.  My guess is that not enough people are using ghcHEAD for this to be a big deal.)

--------------------------------

However, I'd like to try to argue that automatically marking unsupported platforms for our Haskell packages is the best way forward.

My main argument is that _not_ automatically marking unsupported platforms has a poor effort to reward ratio.  A few of the packages on Hackage are widely used, but there is also a long tail of seldom-used packages.  Manually looking at each of our Haskell packages that fail to build on a given system means that we'll be looking at (and fixing up?) many of these unpopular, seldom-used packages.  Since these packages are unlikely to be used (especially on the less popular systems), it doesn't make sense to spend the time fixing them up.  While I think it is great to have lots of Haskell packages available from Nixpkgs, I don't think it makes sense to spend a lot of effort on something that won't benefit many users.

Currently, we handle broken packages in a mostly automated fashion.  If a package fails to build on x86-64_linux, we often just mark it as broken without worrying about it.  If a user ends up wanting to use that package, then they are responsible for sending a PR getting it building.  I think that treating the unsupported platforms similarly is the best path forward, especially for reducing the work for the three of us.  I don't think it makes sense to try to manually handle unsupported platforms, while basically automating marking packages as broken (or vice-versa).

I really think it makes sense to leverage the community for fixing broken packages and unsupported platforms, rather than taking this task on ourselves.  It is difficult to do this without knowledge of darwin and aarch64. Without hardware, it is hard to even try fixing anything.

Another big reason to try to do this automatically is that until these broken builds have been fixed/disabled, the Hydra failed build reports are not as helpful.  I don't want us to "get used to" merging with build errors.

> automated fashion would have an out of sight out of mind effect I don't really like

I can understand this.  My argument to this is that as long as all these problematic builds are fixed/disabled automatically in one commit, it would be easy for someone to revert this commit and start manually trying to fix things.  If no one were to take the effort to do this, I think it speaks to my point above about the effort/reward ratio.
