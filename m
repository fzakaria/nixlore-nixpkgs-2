From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 22:54:22 +0000
Message-ID: <153386.c1005231288@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1005231288
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This minimizes disk space consumption and unnecessary rebuilds because e.g. a local `nix-build` of a project and Hydra disagree on the name of a source tree.

Agreed, but only in cases where fetchFromGitHub is being used alongside other fetchers. Which I'm not aware of any.

An alternative (and my original idea) would be to introduce a `fetchFromGitHubNamed` fetcher, and just recommend people to use it when they are only using fetchFromGitHub as the sole source (100% of current use cases). However, I ditched it when I that would imply a LOT of manual work to review PRs, and be a yet-another-quirky-thing added to Nixpkgs's overflowing quirk budget.

Changing the derivation name would be a one-time storage cost for infrastructure and users, which would eventually resolve itself after a `nix-collect-garbage`.

People can always return to the old "source" derivation name behavior by explicitly giving it that name. I'm only changing the default, and I think "${pname}-${rev}-src" is a better default than "source" for users.

In this PR alone, I found ~20 invalid sha's alone; so this issue does exist in nixpkgs, and in out-of-tree code.
