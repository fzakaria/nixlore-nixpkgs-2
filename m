From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.*: unbreak glirc/matterhorn/QuickCheck/etc
Date: Wed, 25 Nov 2020 13:18:24 +0000
Message-ID: <104770.rc530367283@nixpkgs.nixlore.dev>
In-Reply-To: <104770.patch.a3ccd726ecf0@nixpkgs.nixlore.dev>
References: <104770@nixpkgs.nixlore.dev> <104770.patch.a3ccd726ecf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104770#discussion_r530367283
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -335,7 +338,7 @@ self: super: {
>      then dontCheck super.math-functions # "erf table" test fails on Darwin https://github.com/bos/math-functions/issues/63
>      else super.math-functions;
>    matplotlib = dontCheck super.matplotlib;
> -
> +  matterhorn = doJailbreak super.matterhorn; # this is needed until the end of time

> this is needed until the end of time

Is there some reason why this can't be reported upstream and get the author to fix the bounds in the .cabal file?

For instance, when trying to build `matterhorn` without `doJailbreak`, Cabal complains about:
```console
$ nix-build -A haskellPackages.matterhorn
...
configuring matterhorn-50200.11.0...
CallStack (from HasCallStack):
  $, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1024:20 in Cabal-3.2.0.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:477:12 in Cabal-3.2.0.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.2.0.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.2.0.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.2.0.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.2.0.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing or private dependencies:
aeson >=1.2.3.0 && <1.5,
aspell-pipe ==0.4.*,
skylighting-core ==0.8.*,
strict ==0.3.*,
vty ==5.31.*
```
You can check which versions of these things we have in nixpkgs:
```console
$ nix-broken -A haskellPackages.aeson
/nix/store/kdlv4s53whzllsvv5xqnn15f6lv9z7zi-aeson-1.5.4.1
```
So the `matterhorn.cabal` file would need the `aeson` version bound bumped to probably `aeson  < 1.6`.  The other dependencies should have similar bumps made.

It looks like there are other PRs making these bumps, so the author is probably okay with these types of things: https://github.com/matterhorn-chat/matterhorn/pull/487
