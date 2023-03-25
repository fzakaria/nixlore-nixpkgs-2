From: "Krutonium" <PFCKrutonium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Update Python Dependency from 2 to 38; Update License to MIT from the Vendor'd License
Date: Sat, 25 Mar 2023 17:28:27 +0000
Message-ID: <223107.patch.90e5e1f81cd9@nixpkgs.nixlore.dev>
In-Reply-To: <223107@nixpkgs.nixlore.dev>
References: <223107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223107/commits/90e5e1f81cd908fe52d12766e055daaa98df278f
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/oni2/common.nix  | 6 +++---
 pkgs/applications/editors/oni2/default.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/oni2/common.nix b/pkgs/applications/editors/oni2/common.nix
index 6cd4ddca4a18..6480c608e375 100644
--- a/pkgs/applications/editors/oni2/common.nix
+++ b/pkgs/applications/editors/oni2/common.nix
@@ -4,7 +4,7 @@
 , ripgrep, fontconfig, libGL, libGLU, ncurses, acl, harfbuzz, libjpeg, expat
 , icu58, libpng
 # Build
-, jq, perl, makeWrapper, bash, which, nasm, python2, gn, ninja, cmake, clang
+, jq, perl, makeWrapper, bash, which, nasm, python38, gn, ninja, cmake, clang
 , fixup_yarn_lock, callPackage }:
 
 { variant, version, rev, sha256, fetchDepsSha256, license }:
@@ -31,7 +31,7 @@ let
       gitMinimal
       curlMinimal
       cacert
-      python2
+      python38
       perl
       unzip
       yarn
@@ -98,7 +98,7 @@ in stdenv.mkDerivation (rec {
     perl
     which
     nasm
-    python2
+    python38
     gn
     ninja
     cmake
diff --git a/pkgs/applications/editors/oni2/default.nix b/pkgs/applications/editors/oni2/default.nix
index 6721cf24d96b..68ec4bc6fddd 100644
--- a/pkgs/applications/editors/oni2/default.nix
+++ b/pkgs/applications/editors/oni2/default.nix
@@ -4,9 +4,9 @@ let mkOni2 = callPackage ./common.nix { };
 in mkOni2 rec {
   variant = "oni2";
   license = {
-    fullName = "Outrun Labs End User License Agreement";
-    url = "https://github.com/onivim/oni2/blob/master/Outrun-Labs-EULA-v1.1.md";
-    free = false;
+    fullName = "MIT";
+    url = "https://github.com/onivim/oni2/blob/master/LICENSE.md";
+    free = true;
   };
   version = "0.5.7";
   rev = "v${version}";
