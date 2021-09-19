From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.haskell.compiler.ghc8107Binary: Remove now-incorrect gmp dependency
Date: Sun, 19 Sep 2021 15:07:55 +0000
Message-ID: <138523.c922488786@nixpkgs.nixlore.dev>
In-Reply-To: <138523@nixpkgs.nixlore.dev>
References: <138523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138523#issuecomment-922488786
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 How do you recommend this be tested?

Would building the following things fully test this?

**binary ghcs**

- `haskell.packages.ghc8102Binary.lens`: This would test that the gmp-linked non-musl ghc8102Binary can actually be used to build packages.
- `pkgsMusl.haskell.packages.ghc8102Binary.lens`: This would test that the gmp-linked musl `ghc8102Binary` can be used to build packages.
- `haskell.packages.ghc8107Binary.lens`: This would test that the gmp-linked non-musl ghc8107Binary can actually be used to build packages.
- `pkgsMusl.haskell.packages.ghc8107Binary.lens`: This would test that the non-gmp-linked musl `ghc8107Binary` can be used to build packages.

**ghc8107**

- `haskell.packages.ghc8107.lens`: This would test that a gmp-linked non-musl ghc8107 (which is built with the gmp-linked non-musl ghc865Binary) can be used to build packages.  *edit: I guess this shouldn't actually be affected by this PR at all*
- `pkgsMusl.haskell.packages.ghc8107.lens`: This would test that a gmp-linked musl ghc8107 (which is built with gmp-linked musl ghc8102BinaryMinimal) can be used to build packages.
- `haskell.packages.integer-simple.ghc8107.lens`: This would test that a non-gmp-linked non-musl ghc8107 (which is built with the gmp-linked non-musl ghc865Binary) can be used to build packages.  *edit: I guess this shouldn't actually be affected by this PR at all*
- `pkgsMusl.haskell.packages.integer-simple.ghc8107.lens`: This would test that a non-gmp-linked musl ghc8107 (which is built with gmp-linked musl ghc8102BinaryMinimal) can be used to build packages.

**ghc901**

- `haskell.packages.ghc901.lens`: This would test that a gmp-linked non-musl ghc901 (which is built with the gmp-linked non-musl ghc8102Binary) can be used to build packages.
- `pkgsMusl.haskell.packages.ghc901.lens`: This would test that a gmp-linked musl ghc901 (which is built with gmp-linked musl ghc8102Binary) can be used to build packages.
- `haskell.packages.integer-simple.ghc901.lens`: This would test that a non-gmp-linked non-musl ghc901 (which is built with the gmp-linked non-musl ghc8102Binary) can be used to build packages. 
- `pkgsMusl.haskell.packages.integer-simple.ghc901.lens`: This would test that a non-gmp-linked musl ghc901 (which is built with gmp-linked musl ghc8102Binary) can be used to build packages.

Is this about right?  Do the success of these derivations give a good indication as to whether this PR is correct?  Or is this overkill?

-----------------------------------------------------

The one thing the above derivation list is missing is something like the above `ghc901` section, but where `haskell.compiler.ghc901`, `pkgsMusl.haskell.compiler.ghc901`, `haskell.compiler.integer-simple.ghc901`, `pkgsMusl.haskell.compiler.integer-simple.ghc901` are built using `ghc8107Binary`.

Also, in `pkgs/top-level/haskell-packages.nix`, there is a note that starting from GHC 9, `integer-simple` and `integer-gmp` have been replaced by `ghc-bignum` with `native` and `gmp` backends.  Should these be tested as well??
