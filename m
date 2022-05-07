From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.twisted: use extras-require
Date: Sat, 07 May 2022 01:28:09 +0000
Message-ID: <171890.patch.5ec3ebf9bc9a@nixpkgs.nixlore.dev>
In-Reply-To: <171890@nixpkgs.nixlore.dev>
References: <171890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171890/commits/5ec3ebf9bc9a5b2f184bfdddc265c50bd73d7c65
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/twisted/default.nix        | 54 +++++++++----------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index d657e37aeb4d..e02c81a42dfd 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -28,7 +28,7 @@
 , typing-extensions
 , zope_interface
 
-# for passthru.tests
+  # for passthru.tests
 , cassandra-driver
 , klein
 , magic-wormhole
@@ -45,11 +45,10 @@
 buildPythonPackage rec {
   pname = "twisted";
   version = "22.4.0";
+  format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
-  format = "setuptools";
-
   src = fetchPypi {
     pname = "Twisted";
     inherit version;
@@ -68,15 +67,6 @@ buildPythonPackage rec {
     zope_interface
   ];
 
-  passthru.extras-require = rec {
-    tls = [ pyopenssl service-identity idna ];
-    conch = [ pyasn1 cryptography appdirs bcrypt ];
-    conch_nacl = conch ++ [ pynacl ];
-    serial = [ pyserial ];
-    http2 = [ h2 priority ];
-    contextvars = lib.optionals (pythonOlder "3.7") [ contextvars ];
-  };
-
   postPatch = ''
     echo 'ListingTests.test_localeIndependent.skip = "Timezone issue"'>> src/twisted/conch/test/test_cftp.py
     echo 'ListingTests.test_newFile.skip = "Timezone issue"'>> src/twisted/conch/test/test_cftp.py
@@ -127,8 +117,8 @@ buildPythonPackage rec {
     git
     glibcLocales
     pyhamcrest
-  ] ++ passthru.extras.conch
-  ++ passthru.extras.tls;
+  ] ++ passthru.extras-require.conch
+  ++ passthru.extras-require.tls;
 
   checkPhase = ''
     export SOURCE_DATE_EPOCH=315532800
@@ -137,19 +127,29 @@ buildPythonPackage rec {
     ${python.interpreter} -m twisted.trial twisted
   '';
 
-  passthru.tests = {
-    inherit
-      cassandra-driver
-      klein
-      magic-wormhole
-      scrapy
-      treq
-      txaio
-      txamqp
-      txrequests
-      txtorcon
-      thrift;
-    inherit (nixosTests) buildbot matrix-synapse;
+  passthru = {
+    extras-require = {
+      conch = [ appdirs bcrypt cryptography pyasn1 ];
+      contextvars = lib.optionals (pythonOlder "3.7") [ contextvars ];
+      http2 = [ h2 priority ];
+      serial = [ pyserial ];
+      tls = [ idna pyopenssl service-identity ];
+    };
+
+    tests = {
+      inherit
+        cassandra-driver
+        klein
+        magic-wormhole
+        scrapy
+        treq
+        txaio
+        txamqp
+        txrequests
+        txtorcon
+        thrift;
+      inherit (nixosTests) buildbot matrix-synapse;
+    };
   };
 
   meta = with lib; {
