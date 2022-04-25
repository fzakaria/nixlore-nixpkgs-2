From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [py]qtwebengine: meta.platforms; use in qutebrowser, calibre
Date: Mon, 25 Apr 2022 05:26:08 +0000
Message-ID: <170196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170196
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This four-patch series does the following:

1. `qtwebengine`: implement `meta.platforms` correctly, based on the    current state as of qtwebengine 5.15.8.  Previously, meta.platforms    was simply set to platforms.unix, which is certainly not correct.    In particular, powerpc64le is not supported right now (but see below)

2. `pyqtwebengine`: do not claim enablement for a platform which is    unsupported by `qtwebengine`.

3. `qutebrowser`: do not claim enablement on platforms where the    underlying backend (`pyqtwebkit` or `pyqtwebengine`) is not    enabled.  This is straightforward; if the chosen backend does not    work then `qutebrowser` cannot do much.

4. `calibre`: on platforms where `qtwebengine` is not enabled, simply    omit `qtwebengine` rather than failing the build.  Most of calibre's    functionality does not require a web browser, so disabling calibre    simply because `qtwebengine` is unavailable is overaggressive.

As of this moment `qtwebengine` is not supported on powerpc64le. However that is likely to change soon; the upstream chromium has a full javascript JIT for powerpc64le (which is already used in `nodejs` on powerpc64le), and gentoo is shipping a usable qtwebengine on ppc64:

  https://packages.gentoo.org/packages/dev-qt/qtwebengine

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [X] powerpc64le-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170196
base-commit: e41216311472a24c403dde92a2240842fe88171b
