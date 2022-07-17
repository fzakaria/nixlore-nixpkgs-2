From: "Ankit Pandey" <pandeyan@grinnell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] navidrome: Compile server binary and frontend from source
Date: Sun, 17 Jul 2022 00:16:01 +0000
Message-ID: <181780.patch.d3da58270e4e@nixpkgs.nixlore.dev>
In-Reply-To: <181780@nixpkgs.nixlore.dev>
References: <181780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181780/commits/d3da58270e4edbcbe2d545170573aff6f43d157f
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently use release tarballs and binaries distributed by Navidrome.
Moving to compilation from source allows e.g. compiling from a different
repo or applying arbitrary patches to Navidrome.

The build process and update script is based on that of gotify-server,
which similarly includes a Go backend and React frontend.
---
 pkgs/servers/misc/navidrome/default.nix    |    46 +-
 pkgs/servers/misc/navidrome/source-sha.nix |     1 +
 pkgs/servers/misc/navidrome/ui.nix         |    52 +
 pkgs/servers/misc/navidrome/update.sh      |    45 +
 pkgs/servers/misc/navidrome/vendor-sha.nix |     1 +
 pkgs/servers/misc/navidrome/version.nix    |     1 +
 pkgs/servers/misc/navidrome/yarn.lock      | 13498 ++++++++++++++++++
 pkgs/servers/misc/navidrome/yarndeps.nix   | 14005 +++++++++++++++++++
 8 files changed, 27626 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/servers/misc/navidrome/source-sha.nix
 create mode 100644 pkgs/servers/misc/navidrome/ui.nix
 create mode 100755 pkgs/servers/misc/navidrome/update.sh
 create mode 100644 pkgs/servers/misc/navidrome/vendor-sha.nix
 create mode 100644 pkgs/servers/misc/navidrome/version.nix
 create mode 100644 pkgs/servers/misc/navidrome/yarn.lock
 create mode 100644 pkgs/servers/misc/navidrome/yarndeps.nix

[nixlore: this patch is 1202528 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
diff --git a/pkgs/servers/misc/navidrome/source-sha.nix b/pkgs/servers/misc/navidrome/source-sha.nix
diff --git a/pkgs/servers/misc/navidrome/ui.nix b/pkgs/servers/misc/navidrome/ui.nix
diff --git a/pkgs/servers/misc/navidrome/update.sh b/pkgs/servers/misc/navidrome/update.sh
diff --git a/pkgs/servers/misc/navidrome/vendor-sha.nix b/pkgs/servers/misc/navidrome/vendor-sha.nix
diff --git a/pkgs/servers/misc/navidrome/version.nix b/pkgs/servers/misc/navidrome/version.nix
diff --git a/pkgs/servers/misc/navidrome/yarn.lock b/pkgs/servers/misc/navidrome/yarn.lock
diff --git a/pkgs/servers/misc/navidrome/yarndeps.nix b/pkgs/servers/misc/navidrome/yarndeps.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d3da58270e4edbcbe2d545170573aff6f43d157f.patch
