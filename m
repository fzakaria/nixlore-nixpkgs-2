From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Warmux unstable-2017-10-20 is broken
Date: Mon, 30 Nov 2020 10:23:28 +0000
Message-ID: <105442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105442
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running the warmux binary fails with
```
[ Run game ]
! Error in graphic/surface.cpp:50 (Warmux svn) : Unable to open image file '/nix/store/v6i46v1jaim3b45f1znnw3dqwqsir68i-warmux-unstable-2017-10-20/share/warmux/menu/background_loading.jpg': Failed loading libjpeg.so.62: libjpeg.so.62: cannot open shared object file: No such file or directory

./base/error.cpp:86: Missed assertion "false".
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install warmux
2. `warmux`

**Expected behavior**
Warmux launches

**Additional context**
Manually building and running version 11.04.1 (f7bc33abf09c9a111b7b1d7f4eb6d322ace3efda) works.

I tried editing the expression for the current version, but adding `libjpeg_turbo` to `buildInputs ` does not help.

**Notify maintainers**

`@raskin` – Is this the real maintainer?

@c0bw3b – The author of the update to unstable-2017-10-20

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105442
