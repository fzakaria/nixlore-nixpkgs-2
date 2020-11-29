From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] parted: add lukegb to maintainers
Date: Sun, 29 Nov 2020 22:28:22 +0000
Message-ID: <105407.patch.f27d8094a236@nixpkgs.nixlore.dev>
In-Reply-To: <105407@nixpkgs.nixlore.dev>
References: <105407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105407/commits/f27d8094a236f59b99ef97640110ca9a86373aac
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/parted/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/parted/default.nix b/pkgs/tools/misc/parted/default.nix
index b00a0836021f..03fbcd781ae8 100644
--- a/pkgs/tools/misc/parted/default.nix
+++ b/pkgs/tools/misc/parted/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   doCheck = !stdenv.hostPlatform.isMusl; /* translation test */
   checkInputs = [ check dosfstools e2fsprogs perl python3 util-linux ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Create, destroy, resize, check, and copy partitions";
 
     longDescription = ''
@@ -59,13 +59,13 @@ stdenv.mkDerivation rec {
     '';
 
     homepage = "https://www.gnu.org/software/parted/";
-    license = stdenv.lib.licenses.gpl3Plus;
+    license = licenses.gpl3Plus;
 
-    maintainers = [
-      # Add your name here!
+    maintainers = with maintainers; [
+      lukegb
     ];
 
     # GNU Parted requires libuuid, which is part of util-linux-ng.
-    platforms = stdenv.lib.platforms.linux;
+    platforms = platforms.linux;
   };
 }
