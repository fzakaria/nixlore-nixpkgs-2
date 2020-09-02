From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Wed, 02 Sep 2020 20:26:04 +0000
Message-ID: <95369.c685977470@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-685977470
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things I tested locally:
```
nix-build -A haskell.packages.ghc884.graphql-engine:
Fails with -> Module ‘System.IO.Error’ does not export ‘isResourceVanishedError’.

I tried making base = self.base-compat; but it did not work: https://hackage.haskell.org/package/base-compat-0.11.1/docs/System-IO-Error-Compat.html
```
```
nix-build -A haskellPackages.cachix
-> /nix/store/a1mjx07gni83n011b2max5hfq3qbaxff-cachix-0.3.8
```
```
nix-build -A haskellPackages.hercules-ci-agent
/nix/store/haqfir8haqwl6kx6423ib2grjf8cmjhz-hercules-ci-agent-0.7.4
```
```
nix-build -A haskell.packages.ghc8101.graphql-engine
/nix/store/jdvdaayc73fimvqy8d0545z2kmxirc9s-graphql-engine-1.3.1-beta1
```
```
nix-build -A haskellPackages.HFT
gives -> <no location info>: error:
    `cc' failed in phase `C Compiler'. (Exit code: 1)
```
