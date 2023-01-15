From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.httpie: re-enable tests
Date: Sun, 15 Jan 2023 22:52:25 +0000
Message-ID: <210996.patch.d1e9dfe396fa@nixpkgs.nixlore.dev>
In-Reply-To: <210996@nixpkgs.nixlore.dev>
References: <210996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210996/commits/d1e9dfe396fac31742dd79cd36f5f4b1076dc95a
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpie/default.nix         | 24 ++++++++-----------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/httpie/default.nix b/pkgs/development/python-modules/httpie/default.nix
index 8cf09df8bad7..4545a727f47c 100644
--- a/pkgs/development/python-modules/httpie/default.nix
+++ b/pkgs/development/python-modules/httpie/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , installShellFiles
 , pandoc
 , pythonOlder
@@ -36,6 +37,15 @@ buildPythonPackage rec {
     hash = "sha256-WEe8zSlNckl7bPBi6u8mHQ1/xPw3kE81F8Xr15TchgM=";
   };
 
+  patches = [
+    # in master post 3.2.1
+    (fetchpatch {
+      name = "fix-responses-compat.patch";
+      url = "https://github.com/httpie/httpie/commit/e73c3e6c249b89496b4f81fa20bb449911da79f1.patch";
+      hash = "sha256-L+NVfcDP2brJsjceW4fqtAgn7ca56r8T5sQjcNA1yXo=";
+    })
+  ];
+
   nativeBuildInputs = [
     installShellFiles
     pandoc
@@ -52,7 +62,6 @@ buildPythonPackage rec {
     rich
   ] ++ requests.optional-dependencies.socks;
 
-
   checkInputs = [
     pytest-httpbin
     pytest-lazy-fixture
@@ -90,19 +99,6 @@ buildPythonPackage rec {
   disabledTests = [
     # flaky
     "test_stdin_read_warning"
-    # Re-evaluate those tests with the next release
-    "test_duplicate_keys_support_from_response"
-    "test_invalid_xml"
-    "test_json_formatter_with_body_preceded_by_non_json_data"
-    "test_pretty_options_with_and_without_stream_with_converter"
-    "test_response_mime_overwrite"
-    "test_terminal_output_response_charset_detection"
-    "test_terminal_output_response_charset_override"
-    "test_terminal_output_response_content_type_charset_with_stream"
-    "test_terminal_output_response_content_type_charset"
-    "test_valid_xml"
-    "test_xml_format_options"
-    "test_xml_xhtm"
   ] ++ lib.optionals stdenv.isDarwin [
     # flaky
     "test_daemon_runner"
