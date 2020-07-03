From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Fri, 03 Jul 2020 04:05:23 +0000
Message-ID: <91279.c653332610@nixpkgs.nixlore.dev>
In-Reply-To: <91279@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#issuecomment-653332610
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package doesn't build for ghc 8.10.1 btw:
```
nix-repl> :b nixpkgs.haskell.packages.ghc8101.haskell-language-server
builder for '/nix/store/csy7bipjf6hcqkvzyfa3mksz6gaphq09-data-tree-print-0.1.0.2.drv' failed with exit code 1; last 10 log lines:
    $, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1024:20 in Cabal-3.2.0.0:Distribution.Simple.Configure
    configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:477:12 in Cabal-3.2.0.0:Distribution.Simple.Configure
    configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.2.0.0:Distribution.Simple
    confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.2.0.0:Distribution.Simple.UserHooks
    configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.2.0.0:Distribution.Simple
    defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.2.0.0:Distribution.Simple
    defaultMain, called at Setup.hs:2:8 in main:Main
  Setup: Encountered missing or private dependencies:
  base >=4.8 && <4.14
cannot build derivation '/nix/store/4dc9dn4h0pqqwm854sz56nkfksf5b2d3-brittany-0.12.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9x573ymz2j3387gvhbdrkibhxj0cra1j-haskell-language-server-0.1.0.0.drv': 1 dependencies couldn't be built
[1 built (1 failed), 305 copied (2342.7 MiB), 181.3 MiB DL]
error: build of '/nix/store/9x573ymz2j3387gvhbdrkibhxj0cra1j-haskell-language-server-0.1.0.0.drv' failed
```
