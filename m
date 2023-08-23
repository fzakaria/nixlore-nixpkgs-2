From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 23 Aug 2023 21:56:35 +0000
Message-ID: <237439.r1592470138@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#pullrequestreview-1592470138
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [this comment](https://github.com/NixOS/nixpkgs/pull/250885#issue-1862467201):

> This allows [RFC 140] Simple package paths, part 1b: Enabling the directory structure #237439 to then just fetch the tool from the nixpkgs-unstable channel, without having to do any compilation, allowing it to check all PR's without any delay, even ones that would cause mass rebuilds.

When I first read this, it sounded like CI would always use the latest (as of the moment when CI is run) Hydra binary for `checkReferences` from the `nixpkgs-unstable` channel.

This would be bad, because if a bug in `checkReferences` were preventing CI from passing, we would not be able to fix the bug in the same PR as the change it was incorrectly blocking.  In fact, we would need to not only submit two PRs, but wait for a channel-advance to occur between them.  That would be extremely annoying.

However after briefly skimming this PR, I can't find anything that obviously looks like "fetch the tool from the nixpkgs-unstable channel".

Could you clarify which of these is the case?

1. `checkReferences` is always fetched from Hydra, even if Hydra is out-of-date from the perspective of the PR upon which CI is being run
2. `checkReferences` is fetched using Hydra as a cache, just like every other package

If 1 is correct then that is a serious problem.

If 2 is correct then it's just a wording issue.
