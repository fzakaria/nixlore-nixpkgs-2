From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.haskell.compiler.ghc8107Binary: Remove now-incorrect gmp dependency
Date: Sun, 26 Sep 2021 17:18:17 +0000
Message-ID: <138523.c927339953@nixpkgs.nixlore.dev>
In-Reply-To: <138523@nixpkgs.nixlore.dev>
References: <138523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138523#issuecomment-927339953
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * **Failure:** `pkgsMusl.haskell.compiler.integer-simple.ghc884`
>   ```
>   /build/ghc27986_0/ghc_4.c:7:15: error:
>        error: variable ‘stg_exports_FastString’ has initializer but incomplete type
>           7 | static struct ForeignExportsList stg_exports_FastString = {.exports =  {}, .n_entries =  0};
>             |               ^~~~~~~~~~~~~~~~~~
>     |
>   7 | static struct ForeignExportsList stg_exports_FastString = {.exports =  {}, .n_entries =  0};
>     |               ^
>   
>   /build/ghc27986_0/ghc_4.c:7:61: error:
>        error: ‘struct ForeignExportsList’ has no member named ‘exports’
>           7 | static struct ForeignExportsList stg_exports_FastString = {.exports =  {}, .n_entries =  0};
>             |                                                             ^~~~~~~
>     |
>   7 | static struct ForeignExportsList stg_exports_FastString = {.exports =  {}, .n_entries =  0};
>     |                                                             ^
>   
>   /build/ghc27986_0/ghc_4.c:7:72: error:
>        error: extra brace group at end of initializer
>           7 | static struct ForeignExportsList stg_exports_FastString = {.exports =  {}, .n_entries =  0};
>             |                                                                        ^
>     |
>   7 | static struct ForeignExportsList stg_exports_FastString = {.exports =  {}, .n_entries =  0};
>     |                                                                        ^
>   ```

@sternenseemann Investigating this deeper, I found some odd results:

`let mc = pkgsMusl.haskell.compiler` in:

1. `ghc8102BinaryMinimal` **succeeds** at `mc.ghc884` fine.
2. `ghc8107BinaryMinimal` **fails** at `mc.ghc884`, with the above C error,
   so the `.2` -> `.7` bindist regressed that
3. `ghc8102BinaryMinimal` **fails** at `mc.integer-simple.ghc884`, with the above C error
4. `ghc8102BinaryMinimal` **fails** at `mc.integer-simple.ghc884` with the old expected error
   `ld: cannot find -lgmp`
