From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncssh: 2.24.2 -> 2.24.2-unstable-2026-12-12
Date: Sun, 13 Dec 2026 23:16:11 +0000
Message-ID: <602112.patch.846ba926225b@nixpkgs.nixlore.dev>
In-Reply-To: <602112@nixpkgs.nixlore.dev>
References: <602112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602112/commits/846ba926225bb3c1ce4c9b1c7068ab4ed5c06d42
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ronf/asyncssh/compare/v2.24.2...be3d3c20146c87259486600b6d0905ed6b4c2336

Changelog: https://github.com/ronf/asyncssh/blob/be3d3c20146c87259486600b6d0905ed6b4c2336/docs/changes.rst
---
 pkgs/development/python-modules/asyncssh/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index 595ef16723a8..c07071db3e71 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiofiles,
   bcrypt,
   buildPythonPackage,
   cryptography,
@@ -20,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asyncssh";
-  version = "2.24.2";
+  version = "2.24.2-unstable-2026-12-12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ronf";
     repo = "asyncssh";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-wby8Jo9m5YyJIRlu4XJALMT1XlOSeXE6w14PqmQXS9o=";
+    rev = "be3d3c20146c87259486600b6d0905ed6b4c2336";
+    hash = "sha256-8dtQgJ4AcWJCCOn5qQzA/q9WUYHuRWDI03Q0VJM7EYQ=";
   };
 
   build-system = [ setuptools ];
@@ -51,6 +52,7 @@ buildPythonPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
+    aiofiles
     openssh
     openssl
     pytestCheckHook
@@ -81,7 +83,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Asynchronous SSHv2 Python client and server library";
     homepage = "https://asyncssh.readthedocs.io/";
-    changelog = "https://github.com/ronf/asyncssh/blob/${finalAttrs.src.tag}/docs/changes.rst";
+    changelog = "https://github.com/ronf/asyncssh/blob/${finalAttrs.src.rev}/docs/changes.rst";
     license =
       with lib.licenses;
       OR [
