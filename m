From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Tue, 01 Sep 2020 21:18:44 +0000
Message-ID: <95369.r480123279@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#pullrequestreview-480123279
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

causes regressions in cachix and hercules-ci-agent
```
https://github.com/NixOS/nixpkgs/pull/95369
2 packages failed to build:
cachix hercules-ci-agent

3 packages built:
hasura-cli hasura-graphql-engine neuron-notes
```
cc @domenkozar

failure:
```
builder for '/nix/store/x74iz00q1rzqbnf3if0wjvs8in9rf1w8-optics-extra-0.3.drv' failed with exit code 1; last 10 log lines:
    die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1022:20 in Cabal-3.0.1.0:Distribution.Simple.Configure
    configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:475:12 in Cabal-3.0.1.0:Distribution.Simple.Configure
    configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.0.1.0:Distribution.Simple
    confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.0.1.0:Distribution.Simple.UserHooks
    configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.0.1.0:Distribution.Simple
    defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.0.1.0:Distribution.Simple
    defaultMain, called at Setup.hs:4:8 in main:Main
  Setup: Encountered missing or private dependencies:
  optics-core >=0.3 && <0.3.1
cannot build derivation '/nix/store/hxh2fn8vb3i2lr9rskv7b0pw8w279ys0-insert-ordered-containers-0.2.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1hvhik5ng6cxpiimhycw4fl3cx26vryk-swagger2-2.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a7c6v7fls9cb0yq1sa2p7xl6arqxcv57-servant-swagger-1.1.7.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1aij6rjwx1m1kmqkmjl8d1gpxp6k7678-servant-swagger-ui-core-0.3.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f23x9461awib975ji6fbya01g40fjbk5-servant-auth-swagger-0.2.10.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h19a18vgqj00jyz7pdwc098prw73sllz-cachix-api-0.4.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ixbv571inhlc9bba8sxqcbw2agbxrg14-hercules-ci-api-core-0.1.1.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/8adg3a8injii6rc5mhx962zs64gc8sxk-cachix-0.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qd7d4vrglx0v0hmg1s5kxl2msxlmwjqj-cachix-0.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i96w3d8nids2lhz0dzyiig477xlr2lgj-hercules-ci-api-agent-0.2.2.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ricjji66azz0881q3rj9rglxmk209afa-hercules-ci-agent-0.7.4.drv': 4 dependencies couldn't be built
```
