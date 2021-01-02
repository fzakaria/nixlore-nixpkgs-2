From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callCabal2nix is broken on nixos-20.09
Date: Sat, 02 Jan 2021 18:02:33 +0000
Message-ID: <108246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108246
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Evaluation of the follow expression:
```nix
{ baseNixpkgs ? (import <nixpkgs> {}) }:

let
  nixpkgsSrc = baseNixpkgs.fetchFromGitHub {
    owner = "nixos";
    repo = "nixpkgs";
    rev = "ffb3aab257e8851b558cdc6079241a7eb0c7239e";
    sha256 = "sha256:147d4nsq0334skyr9rghcfnizasvba1pr2rq72axwdldlma0qli1";
  };
  nixpkgs = import nixpkgsSrc {};
in

with nixpkgs;
let
  src = fetchFromGitHub {
    owner = "haskell";
    repo = "Cabal";
    rev = "cabal-install-3.4.0.0-rc3";
    sha256 = "1m1355863s4cj9v4r28b6d4kkhh3m7h6gjn1ziffl76r0xpk94rh";
  };
in
haskellPackages.callCabal2nix "cabal-install" "${src}/cabal-install" {}
```
fails with:
```
builder for '/nix/store/s6dcvlwxbbah99k4kmwcmngrxwimgy2l-cabal2nix-cabal-install.drv' failed with exit code 1; last 2 log lines:
  installing
  cabal2nix: nix-prefetch-url: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
[0 built (1 failed)]
error: build of '/nix/store/s6dcvlwxbbah99k4kmwcmngrxwimgy2l-cabal2nix-cabal-install.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. See above

**Expected behavior**

Evaluation doesn't fail with the above error.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@peti

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.11, NixOS, 20.09.2076.ffb3aab257e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2076.ffb3aab257e, nixpkgs-20.09.2076.ffb3aab257e"`
 - channels(ben): `"nixpkgs-20.09.2076.ffb3aab257e, nixpkgs-20_03-20.03.3310.9518fac712c, nixpkgs-unstable-21.03pre253752.272744825d2, nixos-18.09-18.09.2574.a7e559a5504"`
 - nixpkgs: `/home/ben/.nix-defexpr/channels/nixpkgs`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108246
