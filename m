From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.ghcjs.haskell.packages.ghcHEAD.ghc on x86_64-darwin
Date: Sun, 19 Feb 2023 11:46:47 +0000
Message-ID: <217127.c1435966394@nixpkgs.nixlore.dev>
In-Reply-To: <217127@nixpkgs.nixlore.dev>
References: <217127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217127#issuecomment-1435966394
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting bits:

* hadrian flags: `--flavour=release+split_sections --bignum=native --docs=no-sphinx`
* `--target=js-unknown-ghcjs`
* hadrian `UserSettings.hs`:
```hs
module UserSettings (
    userFlavours, userPackages, userDefaultFlavour,
    verboseCommand, buildProgressColour, successColour, finalStage
    ) where

import Flavour.Type
import Expression
import {-# SOURCE #-} Settings.Default

-- no way to set this via the command line
finalStage :: Stage
finalStage = Stage1

userDefaultFlavour :: String
userDefaultFlavour = "release"

userFlavours :: [Flavour]
userFlavours = []

-- Disable Colours
buildProgressColour :: BuildProgressColour
buildProgressColour = mkBuildProgressColour (Dull Reset)
successColour :: SuccessColour
successColour = mkSuccessColour (Dull Reset)

-- taken from src/UserSettings.hs unchanged, need to be there
userPackages :: [Package]
userPackages = []
verboseCommand :: Predicate
verboseCommand = do
    verbosity <- expr getVerbosity
    return $ verbosity >= Verbose
```
