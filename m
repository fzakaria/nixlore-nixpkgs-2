From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: build using hspec-tasty 1.1.6, hspec-golden 0.1.0.3
Date: Thu, 07 Apr 2022 06:39:51 +0000
Message-ID: <167642.c1091135936@nixpkgs.nixlore.dev>
In-Reply-To: <167642@nixpkgs.nixlore.dev>
References: <167642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167642#issuecomment-1091135936
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converting to draft as it seems there is still some work to do:
```
nix-shell -p nixpkgs-review --run 'nixpkgs-review rev HEAD'

3 packages failed to build:
elmPackages.elm-coverage elmPackages.elm-verify-examples elmPackages.elmi-to-json
```
```
4 packages built:
elmPackages.create-elm-app elmPackages.elm elmPackages.elm-format elmPackages.elm-instrument

error: builder for '/nix/store/fl3xxqz9gxjybdnzf3414xy0jxav7j5n-aeson-2.0.3.0.drv' failed with exit code 1;
       last 10 log lines:
       >   $, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1024:20 in Cabal-3.2.1.0:Distribution.Simple.Configure
       >   configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:477:12 in Cabal-3.2.1.0:Distribution.Simple.Configure
       >   configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.2.1.0:Distribution.Simple
       >   confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.2.1.0:Distribution.Simple.UserHooks
       >   configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.2.1.0:Distribution.Simple
       >   defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.2.1.0:Distribution.Simple
       >   defaultMain, called at Setup.lhs:3:10 in main:Main
       > Setup: Encountered missing or private dependencies:
       > attoparsec >=0.14.2 && <0.15
       >
       For full logs, run 'nix log /nix/store/fl3xxqz9gxjybdnzf3414xy0jxav7j5n-aeson-2.0.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/jsdx1fcpj6hv118fhm5p6jnb9wh7f3j4-yaml-0.11.8.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/51c9pd8kggpqyfnyky4vgsf45l1ifhiv-hpack-0.34.6.drv' failed to build
error: 2 dependencies of derivation '/nix/store/nlwymngfppmg88ki3h38pxn1lb7i00m4-elmi-to-json-1.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ri2fv81fwkbli5mqq41z9z5q8vxs6rc9-elm-verify-examples-5.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gxlvcf6x0rgyj3hrxks8vbyz5mkryddz-elm-coverage-0.4.1.drv' failed to build
error: 3 dependencies of derivation '/nix/store/4xvsg4n2r3pg6f1cjrkbyyrjk475pjr6-review-shell.drv' failed to build
```
