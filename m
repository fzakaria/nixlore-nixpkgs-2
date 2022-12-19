From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 19 -> 20; GHC 9.0.2 -> 9.2.4
Date: Mon, 19 Dec 2022 10:11:05 +0000
Message-ID: <202022.c1357404424@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022#issuecomment-1357404424
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion In theory, Hydra will build and cache everything for us.

If you look at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates, you can see that most things have already been built (at least of this writing).  So if you try building anything _right now_, you should be able to pull most dependencies from the cache.

In practice, there are a few problems:

- Hydra can be slow.
- I've heard that the algorithms for determining what gets build time can be really strange.  We can have a bunch of queued builds, and Hydra can be doing absolutely nothing, but it has decided we're not allowed any more build time for 24 hours or so.
- The darwin and aarch64 builds can sometimes be really flakey, so we often get a bunch of spurious build failures.  Hydra often doesn't know to automatically try to rebuild stuff, so we sometimes have to manually restart builds.

This PR is also particularly bad, because we have a bunch of broken things that aren't correctly marked broken, and we've repeatedly bumped the hackage pin.  But this generally isn't an issue on most `haskell-updates` PRs.
