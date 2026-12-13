From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eliot: 1.18.1 -> 1.19.0
Date: Sun, 13 Dec 2026 07:38:58 +0000
Message-ID: <601726.patch.a160efd478a7@nixpkgs.nixlore.dev>
In-Reply-To: <601726@nixpkgs.nixlore.dev>
References: <601726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601726/commits/a160efd478a70065201c85abe11ef7db56cd4c0f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/itamarst/eliot/compare/1.18.1...1.19.0

Changelog: https://github.com/itamarst/eliot/blob/1.19.0/docs/source/news.rst
---
 pkgs/development/python-modules/eliot/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
index b485190af8e3..7bf9dbffeae4 100644
--- a/pkgs/development/python-modules/eliot/default.nix
+++ b/pkgs/development/python-modules/eliot/default.nix
@@ -11,7 +11,6 @@
 
   # dependencies
   boltons,
-  meteorjson,
   pyrsistent,
   zope-interface,
 
@@ -29,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "eliot";
-  version = "1.18.1";
+  version = "1.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "itamarst";
     repo = "eliot";
     tag = finalAttrs.version;
-    hash = "sha256-szp/ACR9F9pENOGdwPtuOkGrws5PyFMMBkcKho78kyU=";
+    hash = "sha256-S7yjfyBE9eRmUT410PYSfKlrJtCaaFpOX+PPp1JjtyU=";
   };
 
   build-system = [
@@ -47,7 +46,6 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     boltons
-    meteorjson
     pyrsistent
     zope-interface
   ];
@@ -71,7 +69,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Logging library that tells you why it happened";
     homepage = "https://eliot.readthedocs.io";
-    changelog = "https://github.com/itamarst/eliot/blob/${finalAttrs.version}/docs/source/news.rst";
+    changelog = "https://github.com/itamarst/eliot/blob/${finalAttrs.src.rev}/docs/source/news.rst";
     mainProgram = "eliot-prettyprint";
     license = lib.licenses.asl20;
   };
