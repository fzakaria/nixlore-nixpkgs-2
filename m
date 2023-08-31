From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gpxsee: fix compilation on `darwin`
Date: Thu, 31 Aug 2023 00:28:28 +0000
Message-ID: <252466.patch.da18bd17b62e@nixpkgs.nixlore.dev>
In-Reply-To: <252466@nixpkgs.nixlore.dev>
References: <252466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252466/commits/da18bd17b62ecca39b671e43ec66c00f7066277a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpxsee/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/gpxsee/default.nix b/pkgs/applications/misc/gpxsee/default.nix
index 890714c8c9e01..42467e177ab2f 100644
--- a/pkgs/applications/misc/gpxsee/default.nix
+++ b/pkgs/applications/misc/gpxsee/default.nix
@@ -7,7 +7,6 @@
 , qttools
 , qtlocation ? null # qt5 only
 , qtpositioning ? null # qt6 only
-, qtpbfimageplugin
 , qtserialport
 , qtsvg
 , qt5compat ? null # qt6 only
@@ -29,7 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    qtpbfimageplugin
     qtserialport
   ] ++ (if isQt6 then [
     qtbase
