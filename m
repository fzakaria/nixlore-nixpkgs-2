From: "fleimgruber" <fabio.leimgruber@posteo.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] no source provenance attrs
Date: Sat, 23 Jul 2022 19:34:58 +0000
Message-ID: <182633.patch.f1251371e804@nixpkgs.nixlore.dev>
In-Reply-To: <182633@nixpkgs.nixlore.dev>
References: <182633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182633/commits/f1251371e80492c3f935824def60085931733061
X-GitHub-Login: fleimgruber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/jabref/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
index 78fe02e944e5..574dedf4a9de 100644
--- a/pkgs/applications/office/jabref/default.nix
+++ b/pkgs/applications/office/jabref/default.nix
@@ -132,11 +132,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Open source bibliography reference manager";
     homepage = "https://www.jabref.org";
-    sourceProvenance = with sourceTypes; [
-      fromSource
-      binaryBytecode  # source bundles dependencies as jars
-      binaryNativeCode  # source bundles dependencies as jars
-    ];
     license = licenses.gpl2;
     platforms = [ "x86_64-linux" "aarch64-linux" ];
     maintainers = with maintainers; [ gebner linsui ];
