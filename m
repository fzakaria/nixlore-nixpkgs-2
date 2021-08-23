From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] postfixadmin: stdenv.lib -> lib
Date: Mon, 23 Aug 2021 18:31:03 +0000
Message-ID: <135463.patch.52a6502174b2@nixpkgs.nixlore.dev>
In-Reply-To: <135463@nixpkgs.nixlore.dev>
References: <135463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135463/commits/52a6502174b2d7cbdd29abf3c0faa2418b2c0cae
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/postfixadmin/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/postfixadmin/default.nix b/pkgs/servers/postfixadmin/default.nix
index 186d8b5ef091..e561b3931f73 100644
--- a/pkgs/servers/postfixadmin/default.nix
+++ b/pkgs/servers/postfixadmin/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, stdenv }:
+{ fetchFromGitHub, stdenv, lib }:
 
 stdenv.mkDerivation rec {
   pname = "postfixadmin";
@@ -21,8 +21,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Web based virtual user administration interface for Postfix mail servers";
     homepage = "https://postfixadmin.sourceforge.io/";
-    maintainers = with stdenv.lib.maintainers; [ globin ];
-    license = stdenv.lib.licenses.gpl2Plus;
-    platforms = stdenv.lib.platforms.all;
+    maintainers = with lib.maintainers; [ globin ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
   };
 }
