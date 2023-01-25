From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Wed, 25 Jan 2023 03:06:29 +0000
Message-ID: <192197.c1403035046@nixpkgs.nixlore.dev>
In-Reply-To: <192197@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#issuecomment-1403035046
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Allowing functions in `meta.{platforms,badPlatforms}` isn't great for discoverability

Yeah, and Nix's fragile function equality is not something we should expand our reliance upon.  @sternenseemann has [documented](https://code.tvl.fyi/commit/tvix/docs/value-pointer-equality.md?id=094f07ad9ab1d8afb44f1e98bca639c5a1fdd0e9) the full extent of how crazy it is, which goes way beyond just `f != (x: f x)`.  I opened this PR before that situation was fully understood.

> Can `isStatic` be made into a _pattern_ instead?

Not trivially.  But I do think it is possible and was thinking of attempting it.  @ncfavier would you be willing to review the result?  If it turns out to be possible, I will include a revert of b7d097438b9b0f782a707f3295d320d824810864 in that PR.  Handling `isStatic` is the *only* justification for functions in `meta.platforms`.
