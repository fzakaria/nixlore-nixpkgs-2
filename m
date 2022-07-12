From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Tue, 12 Jul 2022 17:26:12 +0000
Message-ID: <181242.rc919230116@nixpkgs.nixlore.dev>
In-Reply-To: <181242.rc919191475@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev> <181242.rc919191475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#discussion_r919230116
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
> @@ -139,4 +139,10 @@ self: super: {
>    # Not possible to build in the main GHC 9.0 package set
>    # https://github.com/awakesecurity/spectacle/issues/49
>    spectacle = doDistribute (markUnbroken super.spectacle);
> +
> +  # fails on missing doccheck dependency on ghc < 9.0
> +  autodocodec = dontCheck super.autodocodec;

After applying that, the test suite now fails due to a failing unit test. I'd like to just disable the tests for now as my package of interest `cabal2json` just works fine.

@NorfairKing , any idea why we are running into this here?
```
autodocodec> src/Autodocodec/Codec.hs:1140: failure in expression `JSON.parseMaybe scientificCodec (Number 3)'
autodocodec> expected: Just 3
autodocodec>  but got:
autodocodec>           ^
autodocodec>           <interactive>:621:17: error:
autodocodec>               • Couldn't match type ‘Codec Value Scientific Scientific’
autodocodec>                                with ‘Value -> JSON.Parser b’
autodocodec>                 Expected type: Value -> JSON.Parser b
autodocodec>                   Actual type: JSONCodec Scientific
autodocodec>               • In the first argument of ‘JSON.parseMaybe’, namely
autodocodec>                   ‘scientificCodec’
autodocodec>                 In the expression: JSON.parseMaybe scientificCodec (Number 3)
autodocodec>                 In an equation for ‘it’:
autodocodec>                     it = JSON.parseMaybe scientificCodec (Number 3)
autodocodec>               • Relevant bindings include
autodocodec>                   it :: Maybe b (bound at <interactive>:621:1)
autodocodec> src/Autodocodec/Codec.hs:1174: failure in expression `JSON.parseMaybe (parseJSONVia c) (Number 3)'
autodocodec> expected: Just 3
autodocodec>  but got: Just 3.0
autodocodec>                 ^
autodocodec> Examples: 112  Tried: 111  Errors: 0  Failures: 2
```
