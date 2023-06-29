From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: Build failure on ghc927 but not ghc928
Date: Thu, 29 Jun 2023 23:42:38 +0000
Message-ID: <240512.c1613925337@nixpkgs.nixlore.dev>
In-Reply-To: <240512@nixpkgs.nixlore.dev>
References: <240512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240512#issuecomment-1613925337
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the bug was of your own making: a1a4c4d6296ec93e72dac23df6965681e384af74. Fix at #240616.

For the future, please try reducing the reproducer first—for reproducing the issue it is enough to build `haskell.packages.ghc928.streamly` for the nixpkgs commit given for you. Your reproducer includes `callCabal2nix`, flake-utils, `shellFor`, a custom overlay and all sorts of things that need to be untangled first before the issue is pinned down. The log already gives a solid hint where that is.
