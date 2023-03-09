From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qt-5/modules/qtbase.nix: set flags for cross compilation
Date: Thu, 09 Mar 2023 09:48:23 +0000
Message-ID: <220314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220314
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit sets the `PKG_CONFIG_SYSROOT_DIR` and `PKG_CONFIG_LIBDIR` environment variables when compiling a cross-targeted `qmake`.  This is required; if these environment variables are unset, `qmake` won't even try to use `pkg-config`.

This commit also writes `LDFLAGS`, `CFLAGS`, and `CXXFLAGS` into `qmake.conf`.

Incorporates:

- https://github.com/NixOS/nixpkgs/pull/220313

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220314
base-commit: 2abbfae038bfed20fec70280fb5e119a093a387c
