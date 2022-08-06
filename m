From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Sat, 06 Aug 2022 22:41:45 +0000
Message-ID: <184041.c1207293212@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#issuecomment-1207293212
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> regex-rure is _generally_ marked as broken in hackage-packages.nix

Ah, right I remember now. The problem is that `regex-rure` only builds with GHC 9.2 and above, so you can only expect `haskell.packages.ghc924.regex-rure` to work and it is marked as broken by default (since that follows the state in the *default* package set). Leaving the override as is is okay (albeit a bit ugly), there doesn't seem to be a better solution due to the overlay chaining.
