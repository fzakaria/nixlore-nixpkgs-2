From: "jboyens" <jboyens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build meson-built derivations (nix build permission denied errors)
Date: Wed, 03 Mar 2021 21:37:39 +0000
Message-ID: <115018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115018
X-GitHub-Login: jboyens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Using nixos-unstable in a flake, a recent rebuild on an un-updated package geoclue2/xdg-desktop-portal-wlr has caused what looks to be a meson bug, but I've been seeing an epidemic of permission denied errors trying to run scripts or other pieces across many derivations in the last week or so.

**To Reproduce**
I do not, unfortunately, have a minimized reproduction. This drv hasn't been updated recently, and it was working properly prior to a nixpkgs update. I plan on trying to bisect the flake to find the breaking commit.

**Expected behavior**
Expected geoclue2/xdg-desktop-portal-wlr to build properly (or at least have a built package on nix cache)

**Screenshots**
```
builder for '/nix/store/37l54ysfjqp8n1kq8lbfrpa1h503afsa-geoclue-2.5.6.drv' failed with exit code 1; last 10 log lines:
  Source dir: /build/source
  Build dir: /build/source/build
  Build type: native build
  Project name: geoclue
  Project version: 2.5.6
  Using 'CC' from environment with value: 'gcc'

  meson.build:1:0: ERROR: Could not invoke sanity test executable: [Errno 13] Permission denied: '/build/source/build/meson-private/sanitycheckc.exe'.
```

```
builder for '/nix/store/s33fjhbkbd7j6n4y88l2zin74gvj7y6w-xdg-desktop-portal-wlr-0.2.0.drv' failed with exit code 1; last 10 log lines:
  Source dir: /build/source
  Build dir: /build/source/build
  Build type: native build
  Project name: xdg-desktop-portal-wlr
  Project version: 0.2.0
  Using 'CC' from environment with value: 'gcc'

  meson.build:1:0: ERROR: Could not invoke sanity test executable: [Errno 13] Permission denied: '/build/source/build/meson-private/sanitycheckc.exe'.

  A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

**Additional context**
This exact derivation has built in the past and no changes have recently been committed.

**Notify maintainers**
@minijackson  

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0, NixOS, 21.05.20210224.f6b5bfd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - nixpkgs: `/nix/store/zfmxqr26bm36kmk22x2zsk0qbcd559qs-source`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: geoclue2 xdg-desktop-portal-wlr
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115018
