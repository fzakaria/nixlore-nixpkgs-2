From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "nixos/gnome3: install nixos wallpapers"
Date: Thu, 21 Apr 2022 08:23:16 +0000
Message-ID: <169553.patch.818ac0c9ae46@nixpkgs.nixlore.dev>
In-Reply-To: <169553@nixpkgs.nixlore.dev>
References: <169553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169553/commits/818ac0c9ae465a9fb51cdfed7814760c501ed2b3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no need to install them when they will not be picked up
by the Appearance panel of GNOME Control Center without
a XML metadata file anyway.

They will be pulled into the closure via overrides
so that is not a concern either.

This reverts commit 7f3bc5b8fabb325c9378094d445762dfd44439f9.
This reverts commit fa607bc93941ae1ccd2e3cd99a93feb214a2958e.
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 258d39d49185..52c50dddf91c 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -439,8 +439,6 @@ in
         gnome-shell-extensions
         gnome-themes-extra
         pkgs.gnome-tour # GNOME Shell detects the .desktop file on first log-in.
-        pkgs.nixos-artwork.wallpapers.simple-dark-gray
-        pkgs.nixos-artwork.wallpapers.simple-dark-gray-bottom
         pkgs.gnome-user-docs
         pkgs.orca
         pkgs.glib # for gsettings
