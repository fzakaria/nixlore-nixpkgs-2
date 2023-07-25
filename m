From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldgallery: drop package
Date: Tue, 25 Jul 2023 23:49:55 +0000
Message-ID: <245459.patch.f747a635d6f0@nixpkgs.nixlore.dev>
In-Reply-To: <245459@nixpkgs.nixlore.dev>
References: <245459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245459/commits/f747a635d6f0bd5c588382cddf0ed923c8d7abe0
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes 'ldgallery' from nixpkgs.
It remains available through the Nix Flake provided by ldgallery.

The package of its "compiler" part was already marked as broken due to
dependencies having gone out of sync with the rest of the Haskell
packages.

The package of its "viewer" part also got out of sync due to changes
in JS dependency manager.
---
 .../configuration-hackage2nix/broken.yaml     |    1 -
 .../configuration-hackage2nix/main.yaml       |    2 -
 .../haskell-modules/non-hackage-packages.nix  |    2 -
 .../graphics/ldgallery/compiler/default.nix   |   42 -
 .../graphics/ldgallery/compiler/generate.sh   |   19 -
 pkgs/tools/graphics/ldgallery/default.nix     |   53 -
 .../graphics/ldgallery/viewer/default.nix     |   49 -
 .../graphics/ldgallery/viewer/generate.sh     |   29 -
 .../ldgallery/viewer/node-composition.nix     |   17 -
 .../ldgallery/viewer/node-packages.nix        | 9570 -----------------
 pkgs/top-level/aliases.nix                    |    1 +
 pkgs/top-level/all-packages.nix               |    4 -
 12 files changed, 1 insertion(+), 9788 deletions(-)
 delete mode 100644 pkgs/tools/graphics/ldgallery/compiler/default.nix
 delete mode 100755 pkgs/tools/graphics/ldgallery/compiler/generate.sh
 delete mode 100644 pkgs/tools/graphics/ldgallery/default.nix
 delete mode 100644 pkgs/tools/graphics/ldgallery/viewer/default.nix
 delete mode 100755 pkgs/tools/graphics/ldgallery/viewer/generate.sh
 delete mode 100644 pkgs/tools/graphics/ldgallery/viewer/node-composition.nix
 delete mode 100644 pkgs/tools/graphics/ldgallery/viewer/node-packages.nix

[nixlore: this patch is 409207 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
diff --git a/pkgs/tools/graphics/ldgallery/compiler/default.nix b/pkgs/tools/graphics/ldgallery/compiler/default.nix
diff --git a/pkgs/tools/graphics/ldgallery/compiler/generate.sh b/pkgs/tools/graphics/ldgallery/compiler/generate.sh
diff --git a/pkgs/tools/graphics/ldgallery/default.nix b/pkgs/tools/graphics/ldgallery/default.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/default.nix b/pkgs/tools/graphics/ldgallery/viewer/default.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/generate.sh b/pkgs/tools/graphics/ldgallery/viewer/generate.sh
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix b/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-packages.nix b/pkgs/tools/graphics/ldgallery/viewer/node-packages.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f747a635d6f0bd5c588382cddf0ed923c8d7abe0.patch
