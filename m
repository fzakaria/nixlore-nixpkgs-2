From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] tecoc: fix indentation
Date: Tue, 20 Oct 2020 08:07:46 +0000
Message-ID: <101127.patch.4f2b3da40e6b@nixpkgs.nixlore.dev>
In-Reply-To: <101127@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127/commits/4f2b3da40e6b03e29d8458cc0c9e9bfd5c359bb9
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/tecoc/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/tecoc/default.nix b/pkgs/applications/editors/tecoc/default.nix
index d94b78ee0ac3..5fc2fb09f423 100644
--- a/pkgs/applications/editors/tecoc/default.nix
+++ b/pkgs/applications/editors/tecoc/default.nix
@@ -15,15 +15,16 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses ];
 
-  makefile = if stdenv.hostPlatform.isDarwin
-  	     then "makefile.osx"
-	     else if stdenv.hostPlatform.isFreeBSD
-  	     then "makefile.bsd"
-  	     else if stdenv.hostPlatform.isOpenBSD
-  	     then "makefile.bsd"
-  	     else if stdenv.hostPlatform.isWindows
-  	     then "makefile.win"
-	     else "makefile.linux"; # I think Linux is a safe default...
+  makefile =
+    if stdenv.hostPlatform.isDarwin
+      then "makefile.osx"
+    else if stdenv.hostPlatform.isFreeBSD
+      then "makefile.bsd"
+    else if stdenv.hostPlatform.isOpenBSD
+      then "makefile.bsd"
+    else if stdenv.hostPlatform.isWindows
+      then "makefile.win"
+    else "makefile.linux"; # I think Linux is a safe default...
 
   makeFlags = [ "CC=${stdenv.cc}/bin/cc" "-C src/" ];
 
