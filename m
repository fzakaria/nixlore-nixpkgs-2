From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.haskell.compiler.ghc8107Binary: Remove now-incorrect gmp dependency
Date: Sun, 19 Sep 2021 21:39:51 +0000
Message-ID: <138523.c922541180@nixpkgs.nixlore.dev>
In-Reply-To: <138523@nixpkgs.nixlore.dev>
References: <138523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138523#issuecomment-922541180
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Personally I'd just build _all_ Haskell packages Hydra builds, and check if any of them regressed, if that's easy (I fail to remember how to do that though). However, all the packages you mentioned build fine for me (see below).

That said, I think it'd be better to test application builds than library ones, given that we were dealing with linker errors.

Recording here some failures and successes:

* **Failure:** `pkgsMusl.haskell.compiler.integer-simple.ghc884`
  ```
  /build/ghc27986_0/ghc_4.c:7:15: error:
       error: variable ‘stg_exports_FastString’ has initializer but incomplete type
          7 | static struct ForeignExportsList stg_exports_FastString = {.exports =  {}, .n_entries =  0};
            |               ^~~~~~~~~~~~~~~~~~
    |
  7 | static struct ForeignExportsList stg_exports_FastString = {.exports =  {}, .n_entries =  0};
    |               ^

  /build/ghc27986_0/ghc_4.c:7:61: error:
       error: ‘struct ForeignExportsList’ has no member named ‘exports’
          7 | static struct ForeignExportsList stg_exports_FastString = {.exports =  {}, .n_entries =  0};
            |                                                             ^~~~~~~
    |
  7 | static struct ForeignExportsList stg_exports_FastString = {.exports =  {}, .n_entries =  0};
    |                                                             ^

  /build/ghc27986_0/ghc_4.c:7:72: error:
       error: extra brace group at end of initializer
          7 | static struct ForeignExportsList stg_exports_FastString = {.exports =  {}, .n_entries =  0};
            |                                                                        ^
    |
  7 | static struct ForeignExportsList stg_exports_FastString = {.exports =  {}, .n_entries =  0};
    |                                                                        ^
  ```
* Success: `pkgsMusl.haskellPackages.hello`
* Success: `pkgsMusl.haskell.compiler.integer-simple.ghc8107`
* Success: `haskell.packages.ghc8102Binary.lens`
* Success: `pkgsMusl.haskell.packages.ghc8102Binary.lens`
* Success: `haskell.packages.ghc8107Binary.lens`
* Success: `pkgsMusl.haskell.packages.ghc8107Binary.lens`
* Success: `haskell.packages.ghc8107.lens`
* Success: `pkgsMusl.haskell.packages.ghc8107.lens`
* Success: `haskell.packages.integer-simple.ghc8107.lens`
* Success: `pkgsMusl.haskell.packages.integer-simple.ghc8107.lens`
* Success: `haskell.packages.ghc901.lens`
* Success: `pkgsMusl.haskell.packages.ghc901.lens`
* Success: `haskell.packages.integer-simple.ghc901.lens`
* Success: `pkgsMusl.haskell.packages.integer-simple.ghc901.lens`
