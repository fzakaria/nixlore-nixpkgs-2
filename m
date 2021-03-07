From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/79] pythonPackages.pycurl: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 21:01:40 +0000
Message-ID: <115365.patch.c891b7b89eb5@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/c891b7b89eb5f60fb642c77815e7ea549a1d3e0c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycurl/default.nix         | 44 +++++++++++--------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
index fe62d1be1ea1..ed65a1d48b60 100644
--- a/pkgs/development/python-modules/pycurl/default.nix
+++ b/pkgs/development/python-modules/pycurl/default.nix
@@ -5,7 +5,7 @@
 , curl
 , openssl
 , bottle
-, pytest
+, pytestCheckHook
 , nose
 , flaky
 }:
@@ -31,34 +31,42 @@ buildPythonPackage rec {
 
   checkInputs = [
     bottle
-    pytest
+    pytestCheckHook
     nose
     flaky
   ];
 
-  # skip impure or flakey tests
-  # See also:
-  #   * https://github.com/NixOS/nixpkgs/issues/77304
-  checkPhase = ''
-    HOME=$TMPDIR pytest tests -k "not test_ssl_in_static_libs \
-                     and not test_keyfunction \
-                     and not test_keyfunction_bogus_return \
-                     and not test_libcurl_ssl_gnutls \
-                     and not test_libcurl_ssl_nss \
-                     and not test_libcurl_ssl_openssl" \
-                 --ignore=tests/getinfo_test.py \
-                 --ignore=tests/memory_mgmt_test.py \
-                 --ignore=tests/multi_memory_mgmt_test.py \
-                 --ignore=tests/multi_timer_test.py
-  '';
-
   preConfigure = ''
     substituteInPlace setup.py --replace '--static-libs' '--libs'
     export PYCURL_SSL_LIBRARY=openssl
   '';
 
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  # skip impure or flakey tests
+  # See also:
+  #   * https://github.com/NixOS/nixpkgs/issues/77304
+  disabledTestPaths = [
+    "tests/getinfo_test.py"
+    "tests/memory_mgmt_test.py"
+    "tests/multi_memory_mgmt_test.py"
+    "tests/multi_timer_test.py"
+  ];
+
+  disabledTests = [
+    "test_keyfunction"
+    "test_keyfunction_bogus_return"
+    "test_libcurl_ssl_gnutls"
+    "test_libcurl_ssl_nss"
+    "test_libcurl_ssl_openssl"
+    "test_ssl_in_static_libs"
+  ];
+
   meta = {
     homepage = "http://pycurl.sourceforge.net/";
     description = "Python wrapper for libcurl";
+    maintainers = [];
   };
 }
