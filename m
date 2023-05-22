From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome: Use npmConfigHook and fetchNpmDeps for the UI bits
Date: Mon, 22 May 2023 20:13:40 +0000
Message-ID: <233484.patch.9a0a5e68bcb9@nixpkgs.nixlore.dev>
In-Reply-To: <233484@nixpkgs.nixlore.dev>
References: <233484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233484/commits/9a0a5e68bcb9c4584ec762128672220f370f2d19
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplifies the moving parts we need to keep around by a lot.

This also obsoletes the custom update script, because nix-update can
handle all hashes we use in this package.

(cherry picked from commit 8dd18f69875f88412105a40279522b110ffe4f5e)
---
 pkgs/servers/misc/navidrome/default.nix       |    51 +-
 pkgs/servers/misc/navidrome/ui/default.nix    |    27 -
 .../misc/navidrome/ui/node-composition.nix    |    17 -
 pkgs/servers/misc/navidrome/ui/node-env.nix   |   686 -
 .../misc/navidrome/ui/node-packages.nix       | 15094 ----------------
 pkgs/servers/misc/navidrome/update.nix        |    28 -
 6 files changed, 31 insertions(+), 15872 deletions(-)
 delete mode 100644 pkgs/servers/misc/navidrome/ui/default.nix
 delete mode 100644 pkgs/servers/misc/navidrome/ui/node-composition.nix
 delete mode 100644 pkgs/servers/misc/navidrome/ui/node-env.nix
 delete mode 100644 pkgs/servers/misc/navidrome/ui/node-packages.nix
 delete mode 100644 pkgs/servers/misc/navidrome/update.nix

[nixlore: this patch is 646602 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
diff --git a/pkgs/servers/misc/navidrome/ui/default.nix b/pkgs/servers/misc/navidrome/ui/default.nix
diff --git a/pkgs/servers/misc/navidrome/ui/node-composition.nix b/pkgs/servers/misc/navidrome/ui/node-composition.nix
diff --git a/pkgs/servers/misc/navidrome/ui/node-env.nix b/pkgs/servers/misc/navidrome/ui/node-env.nix
diff --git a/pkgs/servers/misc/navidrome/ui/node-packages.nix b/pkgs/servers/misc/navidrome/ui/node-packages.nix
diff --git a/pkgs/servers/misc/navidrome/update.nix b/pkgs/servers/misc/navidrome/update.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9a0a5e68bcb9c4584ec762128672220f370f2d19.patch
