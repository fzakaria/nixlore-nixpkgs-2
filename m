From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Wed, 18 Jan 2023 18:03:34 +0000
Message-ID: <184041.c1387491483@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#issuecomment-1387491483
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The proper way to fix this would be to upstream the patch into Cabal itself,

This is not true. The patch is neither a fix nor upstreamable. It makes the *big* assumption that `Cabal` will only be used for nixpkgs based builds which allows us to make the necessary assumptions about `bindir`, `libdir` and friends. This is fine, since we build `cabal-install` with a non-boot `Cabal` (usually) and the circumstances where the code would be hit is kind of rare in “normal” usage. Still, this is a hacky workaround for a Nix-specific problem with Nix-specific assumptions.

> but given that this PR is a) open for half a year and b) fixes the issue, we could let the perfectionism stay aside and merge to fix the bug.

This is not about perfectionism, but about maintainability. *If* we are going to carry a hacky downstream patch for basically forever (it does not seem that upstream is interested in improving dead code elimination for aarch64-darwin), I want to make sure it is as easy as possible to port and review this patch.

Also, half a year of time in which the Haskell maintainer team was fairly occupied and no one with an actual stake in aarch64-darwin did a thorough review of the code. I'm not going to merge GHC patches on the word of `nixpkgs-review` only.
