From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jd-gui: patch to work with Gradle 6
Date: Mon, 12 Dec 2022 21:18:29 +0000
Message-ID: <205841.patch.ea69f1a8b8fe@nixpkgs.nixlore.dev>
In-Reply-To: <205841@nixpkgs.nixlore.dev>
References: <205841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205841/commits/ea69f1a8b8fe2b7b6a7de01a01d74d5a248d6f55
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/jd-gui/default.nix | 35 ++++++++++++++++++++------
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/security/jd-gui/default.nix b/pkgs/tools/security/jd-gui/default.nix
index bfa4132ac025..2663af4ed620 100644
--- a/pkgs/tools/security/jd-gui/default.nix
+++ b/pkgs/tools/security/jd-gui/default.nix
@@ -1,4 +1,16 @@
-{ lib, stdenv, fetchFromGitHub, jre, jdk, gradle_5, makeDesktopItem, copyDesktopItems, perl, writeText, runtimeShell }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, jre
+, jdk
+, gradle_6
+, makeDesktopItem
+, copyDesktopItems
+, perl
+, writeText
+, runtimeShell
+}:
 
 let
   pname = "jd-gui";
@@ -8,14 +20,23 @@ let
     owner = "java-decompiler";
     repo = pname;
     rev = "v${version}";
-    sha256 = "010bd3q2m4jy4qz5ahdx86b5f558s068gbjlbpdhq3bhh4yrjy20";
+    hash = "sha256-QHiZPYFwDQzbXVSuhwzQqBRXlkG9QVU+Jl6SKvBoCwQ=";
   };
 
+  patches = [
+    # https://github.com/java-decompiler/jd-gui/pull/362
+    (fetchpatch {
+      name = "nebula-plugin-gradle-6-compatibility.patch";
+      url = "https://github.com/java-decompiler/jd-gui/commit/91f805f9dc8ce0097460e63c8095ccea870687e6.patch";
+      hash = "sha256-9eaM9Mx2FaKIhGSOHjATKN/CrtvJeXyrH8Mdx8LNtpE=";
+    })
+  ];
+
   deps = stdenv.mkDerivation {
     name = "${pname}-deps";
-    inherit src;
+    inherit src patches;
 
-    nativeBuildInputs = [ jdk perl gradle_5 ];
+    nativeBuildInputs = [ jdk perl gradle_6 ];
 
     buildPhase = ''
       export GRADLE_USER_HOME=$(mktemp -d);
@@ -32,7 +53,7 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "1qil12s0daxpxj5xj5dj6s2k89is0kiir2vcafkm3lasc41acmk3";
+    outputHash = "sha256-gqUyZE+MoZRYCcJx95Qc4dZIC3DZvxee6UQhpfveDI4=";
   };
 
   # Point to our local deps repo
@@ -68,10 +89,10 @@ let
   };
 
 in stdenv.mkDerivation rec {
-  inherit pname version src;
+  inherit pname version src patches;
   name = "${pname}-${version}";
 
-  nativeBuildInputs = [ jdk gradle_5 copyDesktopItems ];
+  nativeBuildInputs = [ jdk gradle_6 copyDesktopItems ];
 
   buildPhase = ''
     export GRADLE_USER_HOME=$(mktemp -d)
