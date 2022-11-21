From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fixes
Date: Mon, 21 Nov 2022 14:42:31 +0000
Message-ID: <202050.rc1028127756@nixpkgs.nixlore.dev>
In-Reply-To: <202050.rc1028117724@nixpkgs.nixlore.dev>
References: <202050@nixpkgs.nixlore.dev> <202050.rc1028117724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202050#discussion_r1028127756
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1840,9 +1813,9 @@ self: super: {
>    # https://github.com/jaspervdj/profiteur/issues/33
>    profiteur = doJailbreak super.profiteur;
>  
> -  # Test suite has overly strict bounds on tasty.
> +  # Test suite has overly strict bounds on tasty, jailbreaking fails.
>    # https://github.com/input-output-hk/nothunks/issues/9
> -  nothunks = doJailbreak super.nothunks;
> +  nothunks = dontCheck super.nothunks;

```
nothunks> test/Test/NoThunks/Class.hs:652:17: error:
nothunks>     • Couldn't match expected type: IO
nothunks>                                       (Hedgehog.Internal.Report.Report Result)
nothunks>                   with actual type: Property
nothunks>                                     -> m0 (Hedgehog.Internal.Report.Report Result)
nothunks>     • Probable cause: ‘checkNamed’ is applied to too few arguments
nothunks>       In the expression:
nothunks>         checkNamed r EnableColor (Just "EXPECTED FAILURE") p
nothunks>       In the second argument of ‘($)’, namely
nothunks>         ‘\ r -> checkNamed r EnableColor (Just "EXPECTED FAILURE") p’
nothunks>       In the second argument of ‘($)’, namely
nothunks>         ‘displayRegion
nothunks>            $ \ r -> checkNamed r EnableColor (Just "EXPECTED FAILURE") p’
nothunks>     |
nothunks> 652 |                 checkNamed r EnableColor (Just "EXPECTED FAILURE") p
nothunks>     |                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```
