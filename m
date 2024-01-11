From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.buildPackages.haskell.compiler.ghc96 fail to build
Date: Thu, 11 Jan 2024 11:07:59 +0000
Message-ID: <208959.c1886895593@nixpkgs.nixlore.dev>
In-Reply-To: <208959@nixpkgs.nixlore.dev>
References: <208959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208959#issuecomment-1886895593
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducing this outside of nixpkgs may be difficult if that's what you are asking, since you won't have `cc-wrapper` (a shell wrapper around gcc/clang which does a couple of things for us), so things will probably work out differently.

My currently inclination is that the bug would show itself like this:

- You have built hadrian with `finalStage = Stage1` in `UserSettings.hs`
- You pass `--flavour=release+fully_static+no_dynamic_ghc+split_sections --bignum=gmp`
- Hadrian still builds/tries to build shared objects for libraries like `rts`.

This issue is somehow solved in 9.8, so maybe looking at the commit history for hadrian may also have some hints. If there are no plans for a 9.6.5, I don't think it is worth investigating though.
