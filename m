From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] tde: init
Date: Mon, 26 Jun 2023 15:11:16 +0000
Message-ID: <239953.patch.2a7d66f54d1c@nixpkgs.nixlore.dev>
In-Reply-To: <239953@nixpkgs.nixlore.dev>
References: <239953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239953/commits/2a7d66f54d1c64c35a76305261fdd7e3ce9a97cb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create that ubiquitous `lib.makeScope pkgs.newScope(self: { . . . })` skeleton.
---
 pkgs/desktops/tde/default.nix   | 9 +++++++++
 pkgs/top-level/all-packages.nix | 2 ++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/desktops/tde/default.nix

diff --git a/pkgs/desktops/tde/default.nix b/pkgs/desktops/tde/default.nix
new file mode 100644
index 000000000000..c58be7fc5883
--- /dev/null
+++ b/pkgs/desktops/tde/default.nix
@@ -0,0 +1,9 @@
+{ config
+, lib
+, pkgs
+}:
+
+lib.makeScope pkgs.newScope (self: let
+  inherit (self) callPackage;
+in {
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a8b324d91da..55b7e366db52 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38304,6 +38304,8 @@ with pkgs;
 
   surf-display = callPackage ../desktops/surf-display { };
 
+  tde = recurseIntoAttrs (callPackage ../desktops/tde { });
+
   xfce = recurseIntoAttrs (callPackage ../desktops/xfce { });
 
   plasma-applet-volumewin7mixer = libsForQt5.callPackage ../applications/misc/plasma-applet-volumewin7mixer { };
