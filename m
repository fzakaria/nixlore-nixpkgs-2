From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] mate.mate-icon-theme-faenza: use gitUpdater
Date: Tue, 27 Sep 2022 22:08:48 +0000
Message-ID: <193248.patch.4d62007aa7cb@nixpkgs.nixlore.dev>
In-Reply-To: <193248@nixpkgs.nixlore.dev>
References: <193248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193248/commits/4d62007aa7cbbb9b03cd5e6a183e899fd48cb560
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-icon-theme-faenza/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/mate/mate-icon-theme-faenza/default.nix b/pkgs/desktops/mate/mate-icon-theme-faenza/default.nix
index 0b46d092c70f..d6d96a33ac14 100644
--- a/pkgs/desktops/mate/mate-icon-theme-faenza/default.nix
+++ b/pkgs/desktops/mate/mate-icon-theme-faenza/default.nix
@@ -5,7 +5,7 @@
 , gtk3
 , mate
 , hicolor-icon-theme
-, mateUpdateScript
+, gitUpdater
 }:
 
 stdenv.mkDerivation rec {
@@ -37,9 +37,9 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  passthru.updateScript = mateUpdateScript {
-    inherit pname version;
-    url = "https://github.com/mate-desktop-legacy-archive/mate-icon-theme-faenza";
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    url = "https://github.com/mate-desktop-legacy-archive/${pname}";
   };
 
   meta = with lib; {
