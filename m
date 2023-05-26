From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes: use system botan
Date: Fri, 26 May 2023 12:39:16 +0000
Message-ID: <234220.patch.14df2b8df8fc@nixpkgs.nixlore.dev>
In-Reply-To: <234220@nixpkgs.nixlore.dev>
References: <234220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234220/commits/14df2b8df8fcf0c95d7ece2ef7e988eb0b429661
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/qownnotes/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
index 298809903fb0..4b0e16591a2f 100644
--- a/pkgs/applications/office/qownnotes/default.nix
+++ b/pkgs/applications/office/qownnotes/default.nix
@@ -11,6 +11,8 @@
 , qt5compat
 , makeWrapper
 , wrapQtAppsHook
+, botan2
+, pkg-config
 }:
 
 let
@@ -30,6 +32,7 @@ stdenv.mkDerivation {
     qmake
     qttools
     wrapQtAppsHook
+    pkg-config
   ] ++ lib.optionals stdenv.isDarwin [ makeWrapper ];
 
   buildInputs = [
@@ -38,8 +41,13 @@ stdenv.mkDerivation {
     qtsvg
     qtwebsockets
     qt5compat
+    botan2
   ] ++ lib.optionals stdenv.isLinux [ qtwayland ];
 
+  qmakeFlags = [
+    "USE_SYSTEM_BOTAN=1"
+  ];
+
   postInstall =
   # Create a lowercase symlink for Linux
   lib.optionalString stdenv.isLinux ''
