From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sun, 10 Dec 2023 11:31:49 +0000
Message-ID: <234470.c1848938382@nixpkgs.nixlore.dev>
In-Reply-To: <234470@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#issuecomment-1848938382
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From a closure size perspective, this isn't much of a difference, so I think that using postgresql.lib is OK here or am I missing something?

It's a 8MB, or 92% reduction in the package size. I don't think it's fair to compare full closures as most of that size comes from openssl and glibc which are shared with pretty much every other package. It's not an insignificant difference when you're trying to ship compact container images. This is something nix/nixpkgs is supposed to be good at, right?

> Please correct me if I'm wrong, but that said, the main concern are cross-builds requiring libpq.so somewhere, correct?

Yes, trying to cross-compile postgresql from darwin to linux has been incredibly painful as a lot of dependencies (that otherwise wouldn't be necessary for libpq) just didn't build. I initially had to do a lot of override workarounds to get it to work. At one point those overrides were spanning 3 layers deep into the dependency tree. I already upstreamed most of those fixes to nixpkgs, so it's a lot easier to cross-compile today. As of right now you only need to disable systemd support to get it to build, so it's not so bad anymore. It still takes a while to build all that though compared to just libpq in isolation. I ended up just using the custom libpq derivation for that reason alone.

> The concern I have is that on postgres upgrades, required fixes for this package will be either missed or an additional burden for the postgresql maintainers because it's e.g. necessary to find out which make incantations are actually needed to only get libpq and nothing else.

I would argue it's probably easier to maintain libpq than the current set of patches and workarounds that try to make it work with a separate `lib` output. It feels like half of the workarounds in that derivation are for moving outputs around and fixing references. None of those would be necessary if libpq was a separate package.

I agree that collaboration with postgresql maintainers is a prerequisite for this to go through. They've been pretty resistant to supporting a separate libpq package though and at the of the day it's their time and effort so I'm not gonna try to push more work on them if that's how they feel about this change. I came up with an alternative libpq-only `postgresql.lib` proposal in #273175. It doesn't solve all my problems, but with most cross-compilation issues fixed, I think it's fine too.
