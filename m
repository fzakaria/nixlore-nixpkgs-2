From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: simplify rebasing instructions
Date: Tue, 02 Aug 2022 10:56:59 +0000
Message-ID: <175352.c1202331290@nixpkgs.nixlore.dev>
In-Reply-To: <175352@nixpkgs.nixlore.dev>
References: <175352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175352#issuecomment-1202331290
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the `...` syntax will fail if there are multiple merge bases. That seems to only happen with criss-cross merges, which I don't think can happen in nixpkgs (at least not between the usual branches) because
1. they're always merged into each other cleanly (i.e. we never merge an *ancestor* of branch A into branch B). If you merge B into A and *then* A into B, that's *not* a criss-cross merge because A is now the best common ancestor between A and B.
2. we don't rewrite history. Apparently things like `git commit --amend` [can](https://stackoverflow.com/a/26371211) create criss-cross situations.

At least I've never run into that issue in nixpkgs.
