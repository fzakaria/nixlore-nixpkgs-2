From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gnome3: Package all the Gnome extensions
Date: Mon, 04 Jan 2021 18:41:33 +0000
Message-ID: <108414.patch.74463a402769@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414/commits/74463a4027691f441e3887ba2c12ae8243f20600
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An automatic way to do this that scales up and requires little manual intervention is really needed. It works by scraping extensions.gnome.org with a python script,
that writes all relevant information into the `extensions.json`. Every attribute of besaid file can be built into a package using `buildShellExtension`.

Extensions are grouped by Gnome shell version for practical reasons. Only extensions for Gnome 3.36 and 3.38 were added, as we don't support legacy Gnome versions.
The extensions are exposed as an attrset, `pkgs.gnome36Extensions` and `pkgs.gnome38Extensions` respectively. The package name of each extensions is generated automatically
from its UUID.

The attribute `pkgs.gnomeExtensions` contains the officially packaged and supported extensions set. It contains all the automatically packaged extensions for the current
Gnome Shell version, which are overwritten by manually packaged ones where needed. Unlike gnomeXYExtensions, the names are not UUIDs, but automatically generated human-
friendly names. Naming collisions – which are tracked in collisions.json – need to be manually resolved in the `extensionRenames` attrset.
---
 .../extensions/buildGnomeExtension.nix        |  42 ++
 .../gnome-3/extensions/collisions.json        |  58 ++
 pkgs/desktops/gnome-3/extensions/default.nix  | 131 +++++
 .../gnome-3/extensions/extensions.json        | 512 ++++++++++++++++++
 .../gnome-3/extensions/update-extensions.py   | 251 +++++++++
 pkgs/top-level/all-packages.nix               |  47 +-
 6 files changed, 998 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix
 create mode 100644 pkgs/desktops/gnome-3/extensions/collisions.json
 create mode 100644 pkgs/desktops/gnome-3/extensions/default.nix
 create mode 100644 pkgs/desktops/gnome-3/extensions/extensions.json
 create mode 100755 pkgs/desktops/gnome-3/extensions/update-extensions.py

[nixlore: this patch is 311385 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix
diff --git a/pkgs/desktops/gnome-3/extensions/collisions.json b/pkgs/desktops/gnome-3/extensions/collisions.json
diff --git a/pkgs/desktops/gnome-3/extensions/default.nix b/pkgs/desktops/gnome-3/extensions/default.nix
diff --git a/pkgs/desktops/gnome-3/extensions/extensions.json b/pkgs/desktops/gnome-3/extensions/extensions.json
diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/74463a4027691f441e3887ba2c12ae8243f20600.patch
