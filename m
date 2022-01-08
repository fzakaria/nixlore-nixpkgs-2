From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sat, 08 Jan 2022 07:58:29 +0000
Message-ID: <140774.c1007904830@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1007904830
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be done with `appendConfigureFlag "--enable-relocatable"` in configuration-common.nix, but it doesn't seem to work:

```
CallStack (from HasCallStack):
  $, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1993:11 in Cabal-3.2.1.0:Distribution.Simple.Configure
  checkRelocatable, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:783:17 in Cabal-3.2.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.2.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.2.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.2.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.2.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Installation directories are not prefix_relative:
InstallDirs {prefix =
"/nix/store/y9j3v034yq8cjiqibkizb99vrv1ch4gf-niv-0.2.19", bindir =
"/nix/store/s5mfn44ks2bfln26syhxlr3w1xrs4j9v-niv-0.2.19-bin/bin", libdir =
Setup: internal error InstallDirs.libsubdir
CallStack (from HasCallStack):
  error, called at libraries/Cabal/Cabal/Distribution/Simple/InstallDirs.hs:142:18 in Cabal-3.2.1.0:Distribution.Simple.InstallDirs
  ```

It doesn't like the fact that niv-0.2.19-bin/bin is not inside niv-0.2.19/.
