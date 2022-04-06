From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `elm-format` fails to build
Date: Wed, 06 Apr 2022 13:44:01 +0000
Message-ID: <167533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167533
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`elm-format` fails to build on latest `master`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Attempt to build `elm-format` on latest `master`

### Expected behavior
Successful build

### Additional context
```
builder for '/nix/store/chv2sni9b6mmz5x82kqyvi4ihh0vsv28-elm-format-test-lib-0.0.0.1.drv' failed with exit code 1; last 10 log lines:
    $, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1024:20 in Cabal-3.2.1.0:Distribution.Simple.Configure
    configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:477:12 in Cabal-3.2.1.0:Distribution.Simple.Configure
    configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.2.1.0:Distribution.Simple
    confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.2.1.0:Distribution.Simple.UserHooks
    configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.2.1.0:Distribution.Simple
    defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.2.1.0:Distribution.Simple
    defaultMain, called at /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs:2:8 in main:Main
  Setup: Encountered missing or private dependencies:
  hspec-golden >=0.1.0.3 && <0.2, tasty-hspec >=1.1.5.1 && <1.2
cannot build derivation '/nix/store/kg1k8zfq2m8wmai06qd1zyq1wklal5hf-elm-format-0.8.5.drv': 1 dependencies couldn't be built
```
See upstream dependency definitions https://github.com/avh4/elm-format/blob/fd1d240f0574879e46b5909377ff6d8a54cbe6be/elm-format-test-lib/elm-format-test-lib.cabal#L41-L45

Interestingly, dependant packages were last updated a long time ago 7d89be36a863 991041b33a18

### Notify maintainers

Not sure who to notify:
```
$ rg 'maintainers' pkgs/development/compilers/elm/packages
pkgs/development/compilers/elm/packages/elm-test-rs.nix
29:    maintainers = [ maintainers.jpagex ];

pkgs/development/compilers/elm/packages/elm-json.nix
37:    maintainers = [ maintainers.turbomack ];
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.8-zen1, NixOS, 21.11 (Porcupine), 21.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/home/rvolosatovs/src/github.com/rvolosatovs/infrastructure/vendor/nixpkgs/nixos-unstable`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167533
