From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates] ghc: Backport compact unwind support
Date: Mon, 04 Apr 2022 10:59:43 +0000
Message-ID: <166571.c1087411055@nixpkgs.nixlore.dev>
In-Reply-To: <166571@nixpkgs.nixlore.dev>
References: <166571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166571#issuecomment-1087411055
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I actually assumed that it'd be new enough or that it'd be okay because it'd be updated somewhat frequently. That appears to have been a little presumptuous.

I've tried to build an updated ghcHEAD, but it fails to build `jailbreak-cabal` because of changes to the cabal file parser.
It's been moved to a seprate package, but also the api has changed.

```
[1 of 2] Compiling Main             ( Main.hs, dist/build/jailbreak-cabal/jailbreak-cabal-tmp/Main.o )

Main.hs:13:41: error:
    Variable not in scope:
      readGenericPackageDescription
        :: Verbosity -> String -> IO GenericPackageDescription
    Suggested fix:
      Perhaps use one of these:
        data constructor ‘GenericPackageDescription’ (imported from Distribution.PackageDescription),
        ‘ppGenericPackageDescription’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘showGenericPackageDescription’ (imported from Distribution.PackageDescription.PrettyPrint)
   |
13 | main = getArgs >>= mapM_ (\cabalFile -> readGenericPackageDescription silent cabalFile >>= writeGenericPackageDescription cabalFile . stripVersionRestrictions)
   |                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

```

I've made a start https://github.com/NixOS/nixpkgs/compare/ghcHEAD-update?expand=1 but it's not something I can actually carry out now, so I don't think a PR should have my name on it :)
