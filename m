From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: fix on macOS
Date: Thu, 01 Dec 2022 03:58:07 +0000
Message-ID: <202754.c1333128682@nixpkgs.nixlore.dev>
In-Reply-To: <202754@nixpkgs.nixlore.dev>
References: <202754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754#issuecomment-1333128682
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense at an abstract level, and again, I see no need to block on it here, but fwiw, I do see two wrinkles at a more concrete level, one related to UX and one related to the semantics of the notional `fetchSapling`.

For the first: IMO, plenty of people who try to use this are going to expect `nix shell nixpkgs#sapling` or their spelling of the equivalent idea to deliver a fully functional shell. Re this thought: following the idiom for git, perhaps bundling that complexity into a separate attribute in order to make `nix shell nixpkgs#saplingFull` work that way would be another reasonable approach?

For the second: while this obviously may evolve in the future, for today, issues like https://github.com/facebook/sapling/issues/177 suggest to me that the sapling implementation is presently actually quite tightly coupled to the GitHub graphql API. As a result... do you have a sense of how likely the notional `fetchSapling` is to wind up requiring some of these extra dependencies [though hopefully still not the node one?] anyway in order to provide the behavior you're hoping for?
