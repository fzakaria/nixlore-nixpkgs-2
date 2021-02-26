From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build python3Full with matplotlib on nixos-unstable-small
Date: Fri, 26 Feb 2021 16:25:38 +0000
Message-ID: <114477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114477
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
For the past week, `python3Full.withPackages (ps: with ps; [ matplotlib ])` is failing to build due to duplicated packages in the dependency closure. Error from `nix build`:
```
error: --- Error --- nix-daemon
builder for '/nix/store/08vmbyimc1inscngppxmrrfsni270dh3-python3.8-freezegun-1.1.0.drv' failed with exit code 1; last 10 log lines:
  Executing pythonRemoveTestsDir
  Finished executing pythonRemoveTestsDir
  running install tests
  no Makefile or custom installCheckPhase, doing nothing
  pythonCatchConflictsPhase
  Found duplicated packages in closure for dependency 'six': 
    six 1.15.0 (/nix/store/v0fi6f4xwmcyk8s30znfy4jvdynxk3rq-python3.8-six-1.15.0/lib/python3.8/site-packages)
    six 1.15.0 (/nix/store/3mrq23jx7f1c2ydyzprxyn6v8mrgfz5z-python3.8-six-1.15.0/lib/python3.8/site-packages)
  
  Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/r8jvlw9qd8si3c8xiqzv3bn188pw87qr-python3.8-Babel-2.7.0.drv' failed to build
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/j6fqlz9w3c93535q26bf2nn5qq6bz4hd-python3.8-sphinx-3.3.1.drv' failed to build
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/b8llxr0vyndjhmf4axgjlzaglymv6dbp-python3.8-matplotlib-3.3.3.drv' failed to build
error: --- Error --- nix
1 dependencies of derivation '/nix/store/kbhdbvslpsrw0dbziaaimsn402q0xln7-python3-3.8.7-env.drv' failed to build
```
Bisecting nixpkgs revealed that upgrading `python3Packages.freezegun` at commit 6ab446cf9ed3c18212712e2998b57725f64cae9a is causing the issue:
```
6ab446cf9ed3c18212712e2998b57725f64cae9a is the first bad commit
commit 6ab446cf9ed3c18212712e2998b57725f64cae9a
Author: Robert Schütz <dev@schuetz-co.de>
Date:   Sun Jan 24 11:47:55 2021 +0100

    python3Packages.freezegun: 1.0.0 -> 1.1.0

 pkgs/development/python-modules/freezegun/default.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)
bisect run success
```
**To Reproduce**
Steps to reproduce the behavior:
1. Checkout the `nixos-unstable-small` branch (or commit 74b9241e60c796ff68876f87916062d54c4aa0f5 specifically)
2. Run `nix-build -E "(import ./. {}).python3Full.withPackages (p: with p; [ matplotlib ])"`

**Expected behavior**
A Python environment with the matplotlib package should have been built.

**Notify maintainers**

python3Packages.matplotlib: @lovek323 @veprbl

No maintainers listed in python3Packages.freezegun.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.15, NixOS, 21.05.20210217.25420cd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(imran): `""`
 - channels(root): `"home-manager, nixos-20.09pre214390.ea79a830dcf"`
 - nixpkgs: `/etc/sources/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.matplotlib, python3Packages.freezegun
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114477
