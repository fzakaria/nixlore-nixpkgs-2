From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome: Package all the GNOME extensions
Date: Thu, 01 Apr 2021 11:39:44 +0000
Message-ID: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
In-Reply-To: <118232@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232/commits/b642ac7b707f26367d63c688c77ddfcd51839f42
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An automatic way to do this that scales up and requires little manual intervention is really needed. It works by scraping extensions.gnome.org with a python script, that writes all relevant information into the `extensions.json`. Every attribute of besaid file can be built into a package using `buildShellExtension`.

Extensions are grouped by GNOME Shell version for practical reasons. Only extensions for GNOME 40 and 3.38 were added, as we don't support legacy GNOME versions.
The extensions are exposed as an attrset, `pkgs.gnome40Extensions` and `pkgs.gnome38Extensions` respectively. The package name of each extensions is generated automatically from its UUID.

The attribute `pkgs.gnomeExtensions` contains the officially packaged and supported extensions set. It contains all the automatically packaged extensions for the current GNOME Shell version, which are overwritten by manually packaged ones where needed. Unlike gnomeXYExtensions, the names are not UUIDs, but automatically generated human-friendly names. Naming collisions – which are tracked in collisions.json – need to be manually resolved in the `extensionRenames` attrset.
---
 pkgs/desktops/gnome/extensions/README.md      |  26 +
 .../gnome/extensions/buildGnomeExtension.nix  |  54 +++
 .../desktops/gnome/extensions/collisions.json |  42 ++
 pkgs/desktops/gnome/extensions/default.nix    |  73 +++
 .../gnome/extensions/extensionRenames.nix     |  29 ++
 .../desktops/gnome/extensions/extensions.json | 450 ++++++++++++++++++
 .../gnome/extensions/manuallyPackaged.nix     |  40 ++
 .../gnome/extensions/update-extensions.py     | 284 +++++++++++
 pkgs/top-level/all-packages.nix               |  49 +-
 9 files changed, 1002 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/desktops/gnome/extensions/README.md
 create mode 100644 pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
 create mode 100644 pkgs/desktops/gnome/extensions/collisions.json
 create mode 100644 pkgs/desktops/gnome/extensions/default.nix
 create mode 100644 pkgs/desktops/gnome/extensions/extensionRenames.nix
 create mode 100644 pkgs/desktops/gnome/extensions/extensions.json
 create mode 100644 pkgs/desktops/gnome/extensions/manuallyPackaged.nix
 create mode 100755 pkgs/desktops/gnome/extensions/update-extensions.py

[nixlore: this patch is 837486 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/README.md b/pkgs/desktops/gnome/extensions/README.md
diff --git a/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b642ac7b707f26367d63c688c77ddfcd51839f42.patch
