From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merkaartor: unstable-2019-11-12 -> unstable-2020-07-07, build with latest libsForQt5
Date: Tue, 05 Jan 2021 12:46:27 +0000
Message-ID: <108476.patch.ceee35111c97@nixpkgs.nixlore.dev>
In-Reply-To: <108476@nixpkgs.nixlore.dev>
References: <108476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108476/commits/ceee35111c97f95b1f414da7fdd7dc0a78bb7026
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also added myself as maintainer
---
 pkgs/applications/misc/merkaartor/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix               | 3 +--
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/merkaartor/default.nix b/pkgs/applications/misc/merkaartor/default.nix
index 79ee45b4c1c4..18abd5b64c99 100644
--- a/pkgs/applications/misc/merkaartor/default.nix
+++ b/pkgs/applications/misc/merkaartor/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "merkaartor";
-  version = "unstable-2019-11-12";
+  version = "unstable-2020-07-07";
 
   src = fetchFromGitHub {
     owner = "openstreetmap";
     repo = "merkaartor";
-    rev = "29b3388680a03f1daac0037a2b504ea710da879a";
-    sha256 = "0h3d3srzl06p2ajq911j05zr4vkl88qij18plydx45yqmvyvh0xz";
+    rev = "0db9132ef4d1ee7910d45c3c00302440297c4603";
+    sha256 = "sha256-Y2pZby/iN4uFv9zh5x9frOqkrGydi3X6i9peEop0C8k=";
   };
 
   nativeBuildInputs = [ makeWrapper qmake pkgconfig ];
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     description = "OpenStreetMap editor";
     homepage = "http://merkaartor.be/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ erictapen ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c11c82800f73..b54d5e1f9b0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22953,8 +22953,7 @@ in
 
   mercurialFull = appendToName "full" (pkgs.mercurial.override { guiSupport = true; });
 
-  # Needs qtwebkit which is broken on qt5.15
-  merkaartor = libsForQt514.callPackage ../applications/misc/merkaartor { };
+  merkaartor = libsForQt5.callPackage ../applications/misc/merkaartor { };
 
   meshlab = libsForQt5.callPackage ../applications/graphics/meshlab { };
 
