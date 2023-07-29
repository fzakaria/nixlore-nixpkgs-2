From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_woodpecker_0.15.11_=E2=86=92_1.0.0?=
Date: Sat, 29 Jul 2023 21:57:19 +0000
Message-ID: <246104.c1656923188@nixpkgs.nixlore.dev>
In-Reply-To: <246104@nixpkgs.nixlore.dev>
References: <246104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246104#issuecomment-1656923188
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice to finally have a v1! 

A few notes:

* the move to `pnpm` is a small problem for packaging the front-end (see #231513)
* I have an old-ish `woodpecker-next` packaged on the NUR, from before they moved to `pnpm`, if you're in a rush to update.

I don't think we'll get the `pnpm` tooling moving soon, however we probably can package `woodpecker` either though:

* using the fork of `pnpm-lock-export` with v6 support.
* use a `package-lock.json` created by hand.

I am partial to the first option, as it keeps the set of packages similar to the one used by upstream rather than a potential different distribution in the lock file.

Finally, as mentioned in the issue, this release includes a bunch of breaking changes. This means updating the package must come with a note in the manual documenting them (simply pointing to up stream's should be fine).
