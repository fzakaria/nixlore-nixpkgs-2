From: "jakobkukla" <jakob.kukla@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] androidenv: fix missing `inherit os`
Date: Tue, 20 Dec 2022 09:19:51 +0000
Message-ID: <206982.patch.63aca4a27d7d@nixpkgs.nixlore.dev>
In-Reply-To: <206982@nixpkgs.nixlore.dev>
References: <206982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206982/commits/63aca4a27d7d722b2ca0558ba45c9372953025fe
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14c7a301611eca4c104765b29ad8706fb0cdecf9)
---
 pkgs/development/mobile/androidenv/compose-android-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index ae7b8d3a1cc8..fb59b1ec88d8 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -250,7 +250,7 @@ rec {
 
     by setting nixpkgs config option 'android_sdk.accept_license = true;'.
   '' else callPackage ./tools.nix {
-    inherit deployAndroidPackage packages toolsVersion;
+    inherit deployAndroidPackage packages toolsVersion os;
 
     postInstall = ''
       # Symlink all requested plugins
