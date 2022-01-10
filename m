From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trio: disable failing tests (Python > 3.9)
Date: Mon, 10 Jan 2022 21:55:51 +0000
Message-ID: <154345.patch.bfa998353277@nixpkgs.nixlore.dev>
In-Reply-To: <154345@nixpkgs.nixlore.dev>
References: <154345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154345/commits/bfa998353277146520fc68de745e53f2be7813e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trio/default.nix           | 62 ++++++++++++++-----
 1 file changed, 45 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
index 0e95da38eaea..1e64252cfcfa 100644
--- a/pkgs/development/python-modules/trio/default.nix
+++ b/pkgs/development/python-modules/trio/default.nix
@@ -1,4 +1,8 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, pythonAtLeast
 , attrs
 , sortedcontainers
 , async_generator
@@ -18,6 +22,8 @@
 buildPythonPackage rec {
   pname = "trio";
   version = "0.19.0";
+  format = "setuptools";
+
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
@@ -25,34 +31,56 @@ buildPythonPackage rec {
     sha256 = "895e318e5ec5e8cea9f60b473b6edb95b215e82d99556a03eb2d20c5e027efe1";
   };
 
-  checkInputs = [ astor pytestCheckHook pyopenssl trustme jedi yapf ];
-  # It appears that the build sandbox doesn't include /etc/services, and these tests try to use it.
+  propagatedBuildInputs = [
+    async_generator
+    attrs
+    idna
+    outcome
+    sniffio
+    sortedcontainers
+  ] ++ lib.optionals (pythonOlder "3.7") [
+    contextvars
+  ];
+
+  checkInputs = [
+    astor
+    jedi
+    pyopenssl
+    pytestCheckHook
+    trustme
+    yapf
+  ];
+
   disabledTests = [
+    # It appears that the build sandbox doesn't include /etc/services, and these tests try to use it
     "getnameinfo"
     "SocketType_resolve"
     "getprotobyname"
     "waitpid"
     "static_tool_sees_all_symbols"
-    # tests pytest more than python
+    # Tests pytest more than Python
     "fallback_when_no_hook_claims_it"
+  ] ++ lib.optionals (pythonAtLeast "3.10") [
+    "test_selected_npn_protocol_when_not_set"
+    "test_open_ssl_over_tcp_stream_and_everything_else"
   ];
 
-  propagatedBuildInputs = [
-    attrs
-    sortedcontainers
-    async_generator
-    idna
-    outcome
-    sniffio
-  ] ++ lib.optionals (pythonOlder "3.7") [ contextvars ];
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.10") [
+    # https://github.com/python-trio/trio/issues/2000
+    "trio/tests/test_ssl.py"
+  ];
 
-  # tests are failing on Darwin
+  # Tests are failing on Darwin
   doCheck = !stdenv.isDarwin;
 
-  meta = {
-    description = "An async/await-native I/O library for humans and snake people";
+  pythonImportsCheck = [
+    "trio"
+  ];
+
+  meta = with lib; {
+    description = "An async/await-native I/O library";
     homepage = "https://github.com/python-trio/trio";
-    license = with lib.licenses; [ mit asl20 ];
-    maintainers = with lib.maintainers; [ catern ];
+    license = with licenses; [ mit asl20 ];
+    maintainers = with maintainers; [ catern ];
   };
 }
