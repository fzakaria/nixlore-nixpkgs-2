From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] allow fetchpatch everywhere, without restrictions
Date: Fri, 16 Sep 2022 17:53:42 +0000
Message-ID: <188587.c1249644719@nixpkgs.nixlore.dev>
In-Reply-To: <188587@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587#issuecomment-1249644719
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we must drop [30a099f](https://github.com/NixOS/nixpkgs/commit/30a099f3628b711b734ef9f18cab264061530b74) until the minimal nix version contains that fix :/

I have reverted 30a099f.

https://github.com/NixOS/nix/pull/7052 just merged, so "minimal nix version" for 30a099f is now known to be "2.12".

Keep in mind that this PR still needs `impure-derivations` which is a Nix 2.8+ feature, so "minimal nix version" for the PR as a whole cannot go any lower than that -- unless there's some trick for adding a `postFetch` to `<nix/fetchurl.nix>` in older versions of Nix.

> In addition to that can you do a treewide change to remove the warnings that fetchpatch cannot be used?

Yes, once this PR is deemed mergeable I would be happy to do that (and squash these commits too).  But a treewide like that will accrue tons of merge conflicts if is is left sitting unmerged, so I'd rather wait until "the last minute" to push that commit into this PR.
