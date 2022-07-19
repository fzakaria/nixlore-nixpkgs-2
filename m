From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Use proper absolute path in haskell builds
Date: Tue, 19 Jul 2022 03:07:35 +0000
Message-ID: <182023.c1188544028@nixpkgs.nixlore.dev>
In-Reply-To: <182023@nixpkgs.nixlore.dev>
References: <182023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182023#issuecomment-1188544028
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sending this!

A couple things:

- Nixpkgs generally asks that your PR titles and commit messages have a specific format: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md.  Can you change this PR so that the commit title and PR title matches the format described in this document?
- We generally ask that haskell-related PRs be based on the `haskell-updates` branch.  Can you rebase this on `haskell-updates` and change the base branch here on github?
- I've personally never seen a package that requires `Setup.hs` to be compiled with one version of GHC, and the actual library to be compiled with a different version of GHC.  Do `cabal-install` and `stack` even support this sort of setup?
- Do you have a package up on GitHub or Hackage that needs this change to build?  What does the Nix code look like for building this package with the PR you have here?
- What sort of testing have you done for this? Have you tested this on different platforms (darwin in particular)?  Have you tested this with things like `pkgsMusl`, `pkgsStatic`, and cross-compilation?  (I'm somewhat wary of merging this without confirming it breaks for any of our supported architectures.)
