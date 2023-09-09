From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `haskellPackages`: `aeson_2_2_0_0` broken
Date: Sat, 09 Sep 2023 06:48:01 +0000
Message-ID: <254183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254183
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On `master`:
```
       > Configuring aeson-2.2.0.0...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Util
s.hs:370:14 in Cabal-3.8.1.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > th-abstraction >=0.5.0.0 && <0.6
       >
       For full logs, run 'nix log /nix/store/am4p4f7aywllgpa152ffiwdmgzww9qmb-aeson-
```
Same on `nixpkgs-unstable` and `haskell-updates`.

I have attempted to fix it. In `configuration-common.nix`:
```
  aeson_2_2_0_0 = super.aeson_2_2_0_0.override {
    th-abstraction = self.th-abstraction_0_5_0_0;
  };
```
```
./maintainers/scripts/haskell/regenerate-hackage-packages.sh
```
This yields a different error:
```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package generic-deriving (generic-deriving-1.14.4-GYdH6VvzffkEJTseYYNVZr) requires th-abstraction-0.4.5.0-CynkUuS8OuAKbGjDnje1Fs
      package bifunctors (bifunctors-5.5.15-7uReqCikONgEdPgNBtpZwY) requires th-abstraction-0.4.5.0-CynkUuS8OuAKbGjDnje1Fs
      package aeson (aeson-2.2.0.0) requires th-abstraction-0.5.0.0-9DktW3NFeja81gCWDW4QEn

```
### Steps To Reproduce
Steps to reproduce the behavior:
```
nix build github:nixos/nixpkgs/master#haskellPackages.aeson_2_2_0_0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254183
