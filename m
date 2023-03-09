From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] qt5.qtwebengine: point build at proper pkg-config for cross
Date: Thu, 09 Mar 2023 10:04:15 +0000
Message-ID: <220319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220319
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling, qmake insists on being able to find a `pkgsHostForTarget`-style `pkg-config` with the name `pkg-config` (no target prefix allowed).

To keep `qmake` happy, this commit creates a one-symlink derivation containing a link `pkg-config` which points to `${targetPrefix}pkg-config`.

This commit also sets the `PKG_CONFIG_EXECUTABLE` environment variable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220319
base-commit: eec92afc64c739a2a65955d5f2eebc1bfd65fe44
