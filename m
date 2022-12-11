From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] offpunk: Move to sourcehut
Date: Sun, 11 Dec 2022 10:30:50 +0000
Message-ID: <205617.patch.1f966060ed1f@nixpkgs.nixlore.dev>
In-Reply-To: <205617@nixpkgs.nixlore.dev>
References: <205617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205617/commits/1f966060ed1fec17457390d0b423fb491db2f842
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project moved to sourcehut:
https://ploum.net/2022-11-15-offpunk17-sourcehut.html
---
 .../applications/networking/browsers/offpunk/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
index 82ba0cab8e24..6aba05f254e8 100644
--- a/pkgs/applications/networking/browsers/offpunk/default.nix
+++ b/pkgs/applications/networking/browsers/offpunk/default.nix
@@ -1,5 +1,5 @@
 {
-  fetchFromGitea,
+  fetchFromSourcehut,
   less,
   lib,
   makeWrapper,
@@ -33,9 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "offpunk";
   version = "1.7.1";
 
-  src = fetchFromGitea {
-    domain = "notabug.org";
-    owner = "ploum";
+  src = fetchFromSourcehut {
+    owner = "~lioploum";
     repo = "offpunk";
     rev = "v${finalAttrs.version}";
     sha256 = "1y1xb1ccsprl0xkn4hlh09j8y5xpdn6r860xlrmk12wfk2xrfbfy";
@@ -60,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "An Offline-First browser for the smolnet ";
-    homepage = "https://notabug.org/ploum/offpunk";
+    homepage = finalAttrs.src.meta.homepage;
     maintainers = with maintainers; [ DamienCassou ];
     platforms = platforms.linux;
     license = licenses.bsd2;
