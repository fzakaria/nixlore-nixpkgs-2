From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reanimate-svg: disable tests & unmark broken
Date: Thu, 23 Jun 2022 04:39:41 +0000
Message-ID: <178511.c1163919863@nixpkgs.nixlore.dev>
In-Reply-To: <178511@nixpkgs.nixlore.dev>
References: <178511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178511#issuecomment-1163919863
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schuelermine Thanks for looking into us.

For the maintainers of the Haskell stuff in Nixpkgs, our biggest concern is that we accidentally mark a package unbroken, when really it _is_ broken.  In general, we are somewhat concerned about marking a package as `dontCheck` when it seems like the tests (and library itself) may actually be broken.

I don't know enough about `reanimate-svg` or `librsvg` to know how to handle this situation you're seeing.  We could just mark it `dontCheck` and be done with it, but we ideally don't want to introduce known-broken packages to our users.  After having played around with it, what is your feeling here?  Does it seem like `reanimate-svg` may actually be broken here in Nixpkgs?

In either case, I'd really suggest creating an issue upstream.  The upstream maintainer may be able to easily say something like, "oh this isn't a problem in practice, feel free to disable the tests".  We could at least link to that discussion in a comment when marking `reanimate-svg` as `dontCheck`.
