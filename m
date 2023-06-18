From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_soupault:_4.4.0_=E2=86=92_4.6.0?=
Date: Sun, 18 Jun 2023 13:54:27 +0000
Message-ID: <238422.patch.cf68bb58a4c4@nixpkgs.nixlore.dev>
In-Reply-To: <238422@nixpkgs.nixlore.dev>
References: <238422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238422/commits/cf68bb58a4c422eb6e7e8fbab1211a09df245d6a
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/PataphysicalSociety/soupault/src/branch/main/CHANGELOG.md
---
 pkgs/tools/typesetting/soupault/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
index 3c3b736bf2c6..f3fa8b67ba7c 100644
--- a/pkgs/tools/typesetting/soupault/default.nix
+++ b/pkgs/tools/typesetting/soupault/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitea
+, fetchpatch
 , ocamlPackages
 , soupault
 , testers
@@ -8,7 +9,7 @@
 let
   pname = "soupault";
 
-  version = "4.4.0";
+  version = "4.6.0";
 in
 ocamlPackages.buildDunePackage {
   inherit pname version;
@@ -22,9 +23,17 @@ ocamlPackages.buildDunePackage {
     owner = "PataphysicalSociety";
     repo = pname;
     rev = version;
-    sha256 = "sha256-M4gaPxBxQ1Bk2C3BwvobYHyaWKIZgQ6buZ6S5wBlvPg=";
+    sha256 = "MblwVacfK9CfoO0TEND+bqdi7iQayBOJKKOhzE7oiVk=";
   };
 
+  patches = lib.lists.optional
+    (lib.strings.versionAtLeast "2.0.0" ocamlPackages.camomile.version)
+    (fetchpatch {
+      name = "camomile-1_x";
+      url = "https://files.baturin.org/software/soupault/soupault-4.6.0-camomile-1.x.patch";
+      sha256 = "J5RGyLDDVRzf6MLLI+73lqClxoovcPD2ZFawk+f6cE4=";
+    });
+
   buildInputs = with ocamlPackages; [
     base64
     camomile
