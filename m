From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snagboot: replace fetchPypi with fetchFromGitHub
Date: Thu, 01 Jun 2023 02:52:05 +0000
Message-ID: <235310.patch.e3411f857581@nixpkgs.nixlore.dev>
In-Reply-To: <235310@nixpkgs.nixlore.dev>
References: <235310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235310/commits/e3411f857581c4f223d32b8dc506495281294712
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The development and release is at GitHub so I'd prefer to use it and
keep my workflow for updating more standard. No changes other then that.

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
(cherry picked from commit 2d3e77efa8c591c4018ff12edeef761072b018fe)
---
 pkgs/applications/misc/snagboot/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/snagboot/default.nix b/pkgs/applications/misc/snagboot/default.nix
index 143b5c1c6a41..5618078d419c 100644
--- a/pkgs/applications/misc/snagboot/default.nix
+++ b/pkgs/applications/misc/snagboot/default.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, fetchPypi
+, fetchFromGitHub
 , pythonRelaxDepsHook
 , python3
 , snagboot
@@ -13,9 +13,11 @@ python3.pkgs.buildPythonApplication rec {
   version = "1.0";
   format = "pyproject";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-wtIcrd3s/ZfdYqi2a2+IvVYnJie5txJy6d2m+GjuhxU=";
+  src = fetchFromGitHub {
+    owner = "bootlin";
+    repo = "snagboot";
+    rev = "v${version}";
+    hash = "sha256-QqGeELm2seX3tIKQvuXp9VsNDah+m9FNcaEVk6TMP0U=";
   };
 
   passthru = {
