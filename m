From: "Jonathan Reeve" <jon.reeve@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ammonite: 2.5.3 -> 2.5.5 and ammonite for Scala 3.2
Date: Fri, 02 Dec 2022 16:34:08 +0000
Message-ID: <204141.patch.a55c06c17dc2@nixpkgs.nixlore.dev>
In-Reply-To: <204141@nixpkgs.nixlore.dev>
References: <204141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204141/commits/a55c06c17dc2e1588236c5c76d025d44bc849aaf
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ammonite/default.nix | 10 +++++++---
 pkgs/top-level/all-packages.nix             |  5 +++--
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index 7d9dbe6f393d..b85593ec4696 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -9,7 +9,7 @@ let
   common = { scalaVersion, sha256 }:
     stdenv.mkDerivation rec {
       pname = "ammonite";
-      version = "2.5.3";
+      version = "2.5.5";
 
       src = fetchurl {
         url =
@@ -84,10 +84,14 @@ let
 in {
   ammonite_2_12 = common {
     scalaVersion = "2.12";
-    sha256 = "sha256-Iov55ohFjcGhur5UEng7aAZJPVua1H/JaKKW6OKS6Zg=";
+    sha256 = "sha256-vW/YhOcS259DT1UFKluiFEHG2MT8PpEGKpWzkvXIvng=";
   };
   ammonite_2_13 = common {
     scalaVersion = "2.13";
-    sha256 = "sha256-dzUhKUQDHrYZ4WyCk4z4CTxb6vK05qfApR/WPOwhA5s=";
+    sha256 = "sha256-hPIdlsweeq6901XylEMdztvVvEiN+8FNC6H/CTmqtA4=";
+  };
+  ammonite_3_2 = common {
+    scalaVersion = "3.2";
+    sha256 = "sha256-j29K0HNgmAzZ7f4uk2xZGtpXNGJcOFSsS2V/XRFQRic=";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86067e061c06..2349dcb0a419 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2456,8 +2456,9 @@ with pkgs;
 
   inherit (callPackages ../development/tools/ammonite {})
     ammonite_2_12
-    ammonite_2_13;
-  ammonite = if scala == scala_2_12 then ammonite_2_12 else ammonite_2_13;
+    ammonite_2_13
+    ammonite_3_2;
+  ammonite = if scala == scala_2_13 then ammonite_2_13 else ammonite_3_2;
 
   amp = callPackage ../applications/editors/amp {};
 
