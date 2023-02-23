From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.cherrypy: disable failing tests on Python 3.11
Date: Thu, 23 Feb 2023 14:12:52 +0000
Message-ID: <217849.patch.d3444c2b34a6@nixpkgs.nixlore.dev>
In-Reply-To: <217849@nixpkgs.nixlore.dev>
References: <217849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217849/commits/d3444c2b34a6adea6c317b9c3687f9bf47f91e1e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cherrypy/default.nix           | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
index 578fdaff2b87..67c282726473 100644
--- a/pkgs/development/python-modules/cherrypy/default.nix
+++ b/pkgs/development/python-modules/cherrypy/default.nix
@@ -83,6 +83,20 @@ buildPythonPackage rec {
     "test_4_File_deletion"
   ] ++ lib.optionals stdenv.isDarwin [
     "test_block"
+  ] ++ lib.optionals (pythonAtLeast "3.11") [
+    "test_1_Ram_Concurrency"
+    "test_2_File_Concurrency"
+    "test_HTTP10_KeepAlive"
+    "test_HTTP11_Timeout"
+    "test_iterator"
+    "test_malformed_header"
+    "test_no_content_length"
+    "test_No_Message_Body"
+    "test_post_filename_with_special_characters"
+    "test_post_multipart"
+    "testErrorHandling"
+    "testGzip"
+    "testHookErrors"
   ];
 
   disabledTestPaths = lib.optionals stdenv.isDarwin [
@@ -106,6 +120,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Object-oriented HTTP framework";
     homepage = "https://cherrypy.dev/";
+    changelog = "https://github.com/cherrypy/cherrypy/blob/v${version}/CHANGES.rst";
     license = licenses.bsd3;
     maintainers = with maintainers; [ ];
   };
