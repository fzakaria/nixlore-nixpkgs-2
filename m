From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107-ghc923: patch haddock to generate correct source links
Date: Tue, 28 Jun 2022 05:06:27 +0000
Message-ID: <177948.c1168227302@nixpkgs.nixlore.dev>
In-Reply-To: <177948@nixpkgs.nixlore.dev>
References: <177948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177948#issuecomment-1168227302
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken a look at the current source docs, and I've confirmed that it is quite annoying to work with the hyperlinked sources, since the links don't work.  This PR does appear to fix things and make the hyperlinked sources quite useful.

---------------------

@lf- We're somewhat reluctant to merge this PR, since we don't want to get into the habit of carrying around a large number of patches on top of GHC here in Nixpkgs, especially for non-critical functionality like this that hasn't been released yet upstream.

However, this does seem like it would be a nice fix, and it is arguably fixing a current bug.

We'd like to merge this PR, but on the condition that you watch the `haskell-updates` branch for any breakage this PR might cause.  Would you be willing to do that, at least for the next week or two?  You'd generally have to watch the following things, and look for any failures due to the additional patch in this PR (although I imagine it is not likely it causes any problems):

- the current `haskell-updates` PR, which is where breakage would occur: https://github.com/NixOS/nixpkgs/pull/179211
- hydra jobset for our `haskell-updates` branch: https://hydra.nixos.org/jobset/nixpkgs/haskell-updates
- daily `haskell-updates` jobset status repo: https://github.com/cdepillabout/nix-haskell-updates-status
