From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_soupault:_4.3.1_=E2=86=92_4.4.0?=
Date: Mon, 30 Jan 2023 09:20:09 +0000
Message-ID: <213528.patch.01aac27f9b50@nixpkgs.nixlore.dev>
In-Reply-To: <213528@nixpkgs.nixlore.dev>
References: <213528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213528/commits/01aac27f9b50351d7c5bc4d22454751fb33a6fc9
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also did some package cleanup like removing `rec`.
---
 pkgs/tools/typesetting/soupault/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
index e6cd6de9e679..3c3b736bf2c6 100644
--- a/pkgs/tools/typesetting/soupault/default.nix
+++ b/pkgs/tools/typesetting/soupault/default.nix
@@ -5,24 +5,31 @@
 , testers
 }:
 
-ocamlPackages.buildDunePackage rec {
+let
   pname = "soupault";
-  version = "4.3.1";
 
-  minimalOCamlVersion = "4.08";
+  version = "4.4.0";
+in
+ocamlPackages.buildDunePackage {
+  inherit pname version;
+
+  minimalOCamlVersion = "4.13";
+
+  duneVersion = "3";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "PataphysicalSociety";
     repo = pname;
     rev = version;
-    sha256 = "sha256-P8PGSJ7TOlnMoTcE5ZXqc7pJe4l+zRhBh0A/2iIJLQI=";
+    sha256 = "sha256-M4gaPxBxQ1Bk2C3BwvobYHyaWKIZgQ6buZ6S5wBlvPg=";
   };
 
   buildInputs = with ocamlPackages; [
     base64
     camomile
     containers
+    digestif
     ezjsonm
     fileutils
     fmt
