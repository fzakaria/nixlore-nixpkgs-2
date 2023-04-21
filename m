From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: delete the NIX_COREFOUNDATION_RPATH sledgehammer
Date: Fri, 21 Apr 2023 12:35:00 +0000
Message-ID: <226048.c1517768538@nixpkgs.nixlore.dev>
In-Reply-To: <226048@nixpkgs.nixlore.dev>
References: <226048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226048#issuecomment-1517768538
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Risky changes to core packages are not allowed now. I don't know darwin stuff really, but at least it's my understanding that this PR can't be merged for 23.05 anymore, according to the schedule: #223562
> 

I don't mind waiting a month to get this merged, but I'd like to shake out problems with the PR before that.

As you can tell from the PR description and commit, I'm surprised this change works at all. So my goal with wider testing is to pinpoint the need for `NIX_COREFOUNDATION_RPATH`, if any. A Hydra run seems perfect for that. I'm also happy with a reviewer pointing out the folly of my ways, or if you can provide me with (a set of) packages that would likely break with this change.

> So perhaps wait a couple of weeks?

For merging, no problem.

> Either way, for the jobset it's better to put the tested commits atop some nixpkgs version that's known to be OK-ish (e.g. master), so that it doesn't mix failures coming from various sources. For example, even `stdenv` won't build for x86_64-darwin on the current `staging-next` branch (and `staging` probably as well).

Rebased to master.
