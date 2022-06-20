From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/41] make installPhase match directory layout of koreader-bin
Date: Mon, 20 Jun 2022 12:25:53 +0000
Message-ID: <178320.patch.39769457e853@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/39769457e8532208f5ae7b8c280c6abde0e9ca3e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 74626dc7d244..cac4e96d1761 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -195,8 +195,19 @@ in stdenv.mkDerivation {
 
   # koreader does not have a separate `make install` target
   installPhase = ''
-    mkdir $out
-    cp -rL koreader-emulator-*/koreader/* $out
+    mkdir -p $out
+
+    mkdir -p $out/share/{applications,pixmaps,man/man1}
+    cp platform/debian/koreader.desktop $out/share/applications/
+    cp resources/koreader.png $out/share/pixmaps/
+    cp platform/debian/koreader.1 $out/share/man/man1
+
+    mkdir -p $out/bin
+    cp source/platform/debian/koreader.sh $out/bin/koreader
+
+    mkdir -p $out/lib
+    cp -rL koreader-emulator-$($(CC) -dumpmachine)/koreader $out/lib/koreader
+
     '' + fonts.installPhase;
 
   meta = with lib; {
