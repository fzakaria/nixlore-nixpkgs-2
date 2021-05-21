From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callHackageDirect of package leads to infinite recursion
Date: Fri, 21 May 2021 18:35:49 +0000
Message-ID: <123913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123913
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Hi, i just wanted to build the latest Haskell `quickspec` package and at the same time learn how to use `callHackageDirect`.
I ran into an infinite recursion and can't tell if i did something stupid or if this is a genuine bug in nxipkgs's haskell subsystem.

**To Reproduce**
Steps to reproduce the behavior:

nix-build the following expression:
```nix
let
  # latest master commit from 2021-05-21
  pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/26b8f68c2de476644b09727746adede89cefe995.tar.gz") {};

  haskell = pkgs.haskellPackages.extend (final: prev: {
    twee-lib = prev.callHackageDirect {
      pkg = "twee-lib";
      ver = "2.3.1";
      sha256 = "1w0f0cvgb9g8pjpm9g9cfa8iy3dri9dsfblp094lvjf44w40h51k";
    } {};
    primitive = prev.callHackageDirect {
      pkg = "primitive";
      ver = "0.7.1.0";
      sha256 = "1mmhfp95wqg6i5gzap4b4g87zgbj46nnpir56hqah97igsbvis7j";
    } {};
    quickspec = prev.callHackageDirect {
      pkg = "quickspec";
      ver = "2.1.5";
      sha256 = "085iqcpy8wwnml26nf459w3cm0vvsm38wq86wxmdkh5ws3l86sys";
    } {};
  });

in
  haskell.quickspec
```
```bash
$ nix-build quickspec.nix --show-trace
error: while evaluating the attribute 'propagatedBuildInputs' of the derivation 'quickspec-2.1.5' at /nix/store/z5add0hm83w2ilka7q9jjjijidzg7zfg-source/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'buildInputs' of the derivation 'constraints-0.13' at /nix/store/z5add0hm83w2ilka7q9jjjijidzg7zfg-source/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'hspec-2.7.10' at /nix/store/z5add0hm83w2ilka7q9jjjijidzg7zfg-source/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'hspec-core-2.7.10' at /nix/store/z5add0hm83w2ilka7q9jjjijidzg7zfg-source/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'tf-random-0.5' at /nix/store/z5add0hm83w2ilka7q9jjjijidzg7zfg-source/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'buildInputs' of the derivation 'primitive-0.7.1.0' at /nix/store/z5add0hm83w2ilka7q9jjjijidzg7zfg-source/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'buildInputs' of the derivation 'base-orphans-0.8.4' at /nix/store/z5add0hm83w2ilka7q9jjjijidzg7zfg-source/pkgs/stdenv/generic/make-derivation.nix:201:11:
infinite recursion encountered, at undefined position
```
**Expected behavior**

I would expect that the expression evaluation finishes and the package build begins.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.20, NixOS, 20.09.4159.a7064e23973 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-20.09.4159.a7064e23973, home-manager-20.09, nixos-unstable-21.05pre289339.83d907fd760"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123913
