From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: enable security hardening flags
Date: Tue, 17 Nov 2020 21:30:23 +0000
Message-ID: <104091.c729225754@nixpkgs.nixlore.dev>
In-Reply-To: <104091@nixpkgs.nixlore.dev>
References: <104091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-729225754
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work in progress.
- Most packages that need to be disabled are because they are required for bootstrapping and the compiler seems to not support PIE. Notably Perl and CPython included. This does not prevent merging, but should be dealt with.
- What is the best way to build and test all packages? I have nearly rebuilt my personal system with `nixos-rebuild build -I nixpkgs=.`.
- Haskell is the only merge preventing issue that I have encountered. For example, `nix-build -A haskellPackages.hscolour` fails to build with errors like `can not be used when making a PIE object; recompile with -fPIC`. [GHC supports PIE and PIC](https://gitlab.haskell.org/ghc/ghc/-/commit/3625728a0e3a9b56c2b85ae7ea8bcabdd83ece6a) but I am unsure how to get it to work or disable it with how it is packaged. Would really appreciate help with this since it blocks this significant security feature for everything else. @marcweber @kosmikus @peti @lostnet
- I am also investigating enabling stack clash protection. If this pull request is blocked for long by the Haskell issue, then I might just include that as well to prevent rebuilds.
