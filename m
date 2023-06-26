From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3.pkgs.watchdog: avoid eventlet dependency on pypy, cleanups
Date: Mon, 26 Jun 2023 20:10:04 +0000
Message-ID: <239994.patch.00000033e07d@nixpkgs.nixlore.dev>
In-Reply-To: <239994@nixpkgs.nixlore.dev>
References: <239994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239994/commits/00000033e07de0fb6b269aed1e5315122f5407ef
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eventlet does not support pypy
---
 pkgs/development/python-modules/watchdog/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index 4e4f491e23ae..a43cd2c6bd39 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -3,9 +3,9 @@
 , buildPythonPackage
 , CoreServices
 , eventlet
-, fetchpatch
 , fetchPypi
 , flaky
+, isPyPy
 , pytest-timeout
 , pytestCheckHook
 , pythonOlder
@@ -39,10 +39,11 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    eventlet
     flaky
     pytest-timeout
     pytestCheckHook
+  ] ++ lib.optionals (!isPyPy) [
+    eventlet
   ] ++ passthru.optional-dependencies.watchmedo;
 
   postPatch = ''
@@ -54,7 +55,7 @@ buildPythonPackage rec {
   pytestFlagsArray = [
     "--deselect=tests/test_emitter.py::test_create_wrong_encoding"
     "--deselect=tests/test_emitter.py::test_close"
-  ] ++ lib.optionals (stdenv.isDarwin) [
+  ] ++ lib.optionals stdenv.isDarwin [
     # fails to stop process in teardown
     "--deselect=tests/test_0_watchmedo.py::test_auto_restart_subprocess_termination"
     # assert cap.out.splitlines(keepends=False).count('+++++ 0') == 2 != 3
@@ -89,7 +90,7 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # tests timeout easily
     "tests/test_inotify_buffer.py"
-  ] ++ lib.optionals (stdenv.isDarwin) [
+  ] ++ lib.optionals stdenv.isDarwin [
     # segfaults the testsuite
     "tests/test_emitter.py"
     # unsupported on x86_64-darwin
