From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] libpwquality: reduce use of `with lib;`
Date: Mon, 07 Feb 2022 22:15:40 +0000
Message-ID: <158513.patch.7d84a0f8ae94@nixpkgs.nixlore.dev>
In-Reply-To: <158513@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513/commits/7d84a0f8ae948e8201b681019eb753841524812f
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpwquality/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libpwquality/package.nix b/pkgs/by-name/li/libpwquality/package.nix
index 3d9c4099eb45..f490b9fc4a38 100644
--- a/pkgs/by-name/li/libpwquality/package.nix
+++ b/pkgs/by-name/li/libpwquality/package.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
       (callPackage ../../../../nixos/modules/security/pwquality/pwquality-conf-format.nix { }).tests;
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/libpwquality/libpwquality";
     description = "Password quality checking and random password generation library";
     longDescription = ''
@@ -106,12 +106,14 @@ stdenv.mkDerivation (finalAttrs: {
       function and PAM module that can be used instead of pam_cracklib. The
       module supports all the options of pam_cracklib.
     '';
-    license = with licenses; [
+    license = with lib.licenses; [
       bsd3
       # or
       gpl2Plus
     ];
-    maintainers = with maintainers; [ jk ];
-    platforms = platforms.unix;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+    platforms = lib.platforms.unix;
   };
 })
