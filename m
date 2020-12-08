From: "InternetUnexplorer" <internetunexplorer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-workspace: fix QtQuick style used by KCMs
Date: Tue, 08 Dec 2020 23:11:46 +0000
Message-ID: <106396.patch.fbae779dfcd3@nixpkgs.nixlore.dev>
In-Reply-To: <106396@nixpkgs.nixlore.dev>
References: <106396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106396/commits/fbae779dfcd3468f1a230e2604209ed3cdc9e178
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The KCMs now use the style provided by `qqc2-desktop-style` instead of
the default QtQuick one.
---
 pkgs/desktops/plasma-5/plasma-workspace/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
index 8df146068cf2..6472856cd9b7 100644
--- a/pkgs/desktops/plasma-5/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
@@ -15,7 +15,7 @@
   appstream-qt,
 
   qtgraphicaleffects, qtquickcontrols, qtquickcontrols2, qtscript, qttools,
-  qtwayland, qtx11extras,
+  qtwayland, qtx11extras, qqc2-desktop-style,
 }:
 
 let inherit (lib) getBin getLib; in
@@ -34,7 +34,8 @@ mkDerivation {
     libqalculate networkmanager-qt phonon plasma-framework prison solid
     kholidays kquickcharts appstream-qt
 
-    qtgraphicaleffects qtquickcontrols qtquickcontrols2 qtscript qtwayland qtx11extras
+    qtgraphicaleffects qtquickcontrols qtquickcontrols2 qtscript qtwayland
+    qtx11extras qqc2-desktop-style
   ];
   propagatedUserEnvPkgs = [ qtgraphicaleffects ];
   outputs = [ "out" "dev" ];
