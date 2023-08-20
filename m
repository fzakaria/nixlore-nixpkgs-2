From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rc: enable lineEditingLibrary
Date: Sun, 20 Aug 2023 00:50:10 +0000
Message-ID: <250277.patch.12fca0c64171@nixpkgs.nixlore.dev>
In-Reply-To: <250277@nixpkgs.nixlore.dev>
References: <250277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250277/commits/12fca0c641718cc10b2af43a238d5f4361b690db
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/rc/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/rc/default.nix b/pkgs/shells/rc/default.nix
index 422eb3d506ed..1e1e968e7333 100644
--- a/pkgs/shells/rc/default.nix
+++ b/pkgs/shells/rc/default.nix
@@ -1,16 +1,23 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, pkgsStatic
 , byacc
 , ed
 , ncurses
 , readline
 , installShellFiles
-, pkgsStatic
 , historySupport ? true
 , readlineSupport ? true
+, lineEditingLibrary ? if (stdenv.hostPlatform.isDarwin
+                           || stdenv.hostPlatform.isStatic)
+                       then "null"
+                       else "readline"
 }:
 
+assert lib.elem lineEditingLibrary [ "null" "edit" "editline" "readline" "vrl" ];
+assert !(lib.elem lineEditingLibrary [ "edit" "editline" "vrl" ]); # broken
+assert (lineEditingLibrary == "readline") -> readlineSupport;
 stdenv.mkDerivation (finalAttrs: {
   pname = "rc";
   version = "unstable-2023-06-14";
@@ -59,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=${placeholder "out"}"
     "MANPREFIX=${placeholder "man"}/share/man"
     "CPPFLAGS=\"-DSIGCLD=SIGCHLD\""
+    "EDIT=${lineEditingLibrary}"
   ];
 
   buildFlags = [
@@ -79,9 +87,9 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/rakitzis/rc";
     description = "The Plan 9 shell";
-    license = lib.licenses.zlib;
+    license = [ lib.licenses.zlib ];
+    mainProgram = "rc";
     maintainers = with lib.maintainers; [ ramkromberg AndersonTorres ];
     platforms = lib.platforms.unix;
-    mainProgram = "rc";
   };
 })
