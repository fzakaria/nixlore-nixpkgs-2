From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] drawterm: use fetchFromShitHub
Date: Mon, 17 Jul 2023 03:57:04 +0000
Message-ID: <243902.patch.8cda648ea34d@nixpkgs.nixlore.dev>
In-Reply-To: <243902@nixpkgs.nixlore.dev>
References: <243902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243902/commits/8cda648ea34d740a691e6d09c8345847895bcccd
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/drawterm/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/admin/drawterm/default.nix b/pkgs/tools/admin/drawterm/default.nix
index 8451d8b687ff..2c70ceb56c38 100644
--- a/pkgs/tools/admin/drawterm/default.nix
+++ b/pkgs/tools/admin/drawterm/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
-, fetchgit
+, fetchFromShitHub
+, unstableGitUpdater
 , installShellFiles
 , makeWrapper
 , xorg
@@ -19,10 +20,12 @@ stdenv.mkDerivation {
   pname = "drawterm";
   version = "unstable-2023-06-27";
 
-  src = fetchgit {
-    url = "git://git.9front.org/plan9front/drawterm";
+  src = fetchFromShitHub {
+    domain = "git.9front.org";
+    owner = "plan9front";
+    repo = "drawterm";
     rev = "36debf46ac184a22c6936345d22e4cfad995948c";
-    sha256 = "ebqw1jqeRC0FWeUIO/HaEovuwzU6+B48TjZbVJXByvA=";
+    hash = "sha256-ebqw1jqeRC0FWeUIO/HaEovuwzU6+B48TjZbVJXByvA=";
   };
 
   enableParallelBuilding = true;
@@ -54,6 +57,8 @@ stdenv.mkDerivation {
     installManPage drawterm.1
   '';
 
+  passthru.updateScript = unstableGitUpdater { deepClone = true; };
+
   meta = with lib; {
     description = "Connect to Plan 9 CPU servers from other operating systems.";
     homepage = "https://drawterm.9front.org/";
