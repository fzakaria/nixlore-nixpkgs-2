From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] _experimental-update-script-combinators: rename from update-script-combinators
Date: Sat, 20 Aug 2022 20:50:02 +0000
Message-ID: <187639.patch.6c4f098ee54f@nixpkgs.nixlore.dev>
In-Reply-To: <187639@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639/commits/6c4f098ee54fdd4490f8c8304560609775e0419c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make it obvious they are not stable yet.
---
 pkgs/desktops/gnome/core/evolution-data-server/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix                            | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/gnome/core/evolution-data-server/default.nix b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
index ea4616a23306..a7d4673158b5 100644
--- a/pkgs/desktops/gnome/core/evolution-data-server/default.nix
+++ b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
@@ -7,7 +7,7 @@
 , coccinelle
 , pkg-config
 , gnome
-, update-script-combinators
+, _experimental-update-script-combinators
 , python3
 , gobject-introspection
 , gettext
@@ -158,9 +158,9 @@ stdenv.mkDerivation rec {
           versionPolicy = "odd-unstable";
         };
 
-        updateGsettingsPatch = update-script-combinators.copyAttrOutputToFile "evolution-data-server.hardcodeGsettingsPatch" ./hardcode-gsettings.patch;
+        updateGsettingsPatch = _experimental-update-script-combinators.copyAttrOutputToFile "evolution-data-server.hardcodeGsettingsPatch" ./hardcode-gsettings.patch;
       in
-      update-script-combinators.sequence [
+      _experimental-update-script-combinators.sequence [
         updateSource
         updateGsettingsPatch
       ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ff2d2dad3ac..eca21f6275b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -124,7 +124,7 @@ with pkgs;
 
   genericUpdater = callPackage ../common-updater/generic-updater.nix { };
 
-  update-script-combinators = callPackage ../common-updater/combinators.nix { };
+  _experimental-update-script-combinators = callPackage ../common-updater/combinators.nix { };
 
   gitUpdater = callPackage ../common-updater/git-updater.nix { };
 
