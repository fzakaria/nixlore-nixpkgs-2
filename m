From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New functions for pkgs.haskell.lib
Date: Wed, 12 Apr 2023 23:37:23 +0000
Message-ID: <225945.c1506099378@nixpkgs.nixlore.dev>
In-Reply-To: <225945@nixpkgs.nixlore.dev>
References: <225945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225945#issuecomment-1506099378
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`getHaskellPackagesDeps` and `ghcForPackages` sort of sound related to `shellFor`.  Maybe some of the internals of `shellFor` could be factored out into separate functions?

> It may be useful to provide a wrapper for cabal that puts the ghc with packages on PATH of cabal

People have argued in the past that `cabal-install` should pull in GHC, since GHC is required for using `cabal-install`.  The reason we haven't done this is because people often use `cabal-install` with different versions of GHC.  Or even do something like getting GHC from their system package manager, and getting `cabal-install` from Nixpkgs.

Having some sort of wrapper around `cabal-install` that locks it to a specific GHC version seems like it might satisfy this request.  But I don't really know how I feel about it.
