From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary of Haskell package Ormolu is not linked into Haskell environment
Date: Thu, 25 Feb 2021 05:37:27 +0000
Message-ID: <113684.c785626479@nixpkgs.nixlore.dev>
In-Reply-To: <113684@nixpkgs.nixlore.dev>
References: <113684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113684#issuecomment-785626479
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dschrempf

```nix
myGHCVersion.myHaskellPackages
```

This is creating a GHC with a package database with the Haskell packages in `myHaskellPackages`.  It doesn't have anything to do with what binaries are available.  (In practice it may pull different binaries into the environment, but like you've discovered with `ormolu`, there is no guarantee that this will happen.)

In general, you don't want packages like ormolu and ghcid to be in the GHC package database you are using for Haskell development, you just want their executables available on the PATH.

It appears that you're trying to get an environment with a bunch of Haskell binaries available (but _not_ trying to get a GHC with a given Haskell package database), so you might be better off using `mkShell` than something like `ghcWithPackages`.
