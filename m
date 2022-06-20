From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] haskellPackages: update stackage and hackage
Date: Mon, 20 Jun 2022 08:57:15 +0000
Message-ID: <178022.c1160168174@nixpkgs.nixlore.dev>
In-Reply-To: <178022@nixpkgs.nixlore.dev>
References: <178022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178022#issuecomment-1160168174
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I wasn't sure how quick I'd be about fixing it and it's not really a serious problem, hence my comment.

Anyways, the problem was that hackage2nix would unconditionally discard platform information set in the cabal2nix library (via the PostProcess mechanism). I proposed a fix for this at https://github.com/NixOS/cabal2nix/pull/560 which falls back to what cabal2nix returns if there the hackage2nix config file has no corresponding entry.

When this PR is merged we can simply update `cabal2nix-unstable` and regenerate the package set.
