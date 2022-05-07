From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.twisted: add some key reverse dependencies to passthru.tests
Date: Sat, 07 May 2022 01:28:08 +0000
Message-ID: <171890.patch.06737d2879bd@nixpkgs.nixlore.dev>
In-Reply-To: <171890@nixpkgs.nixlore.dev>
References: <171890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171890/commits/06737d2879bd33a65540ebd69431e457e92fe075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/twisted/default.nix        | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index 85b9aa5dc471..d657e37aeb4d 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -27,6 +27,19 @@
 , setuptools
 , typing-extensions
 , zope_interface
+
+# for passthru.tests
+, cassandra-driver
+, klein
+, magic-wormhole
+, scrapy
+, treq
+, txaio
+, txamqp
+, txrequests
+, txtorcon
+, thrift
+, nixosTests
 }:
 
 buildPythonPackage rec {
@@ -124,6 +137,21 @@ buildPythonPackage rec {
     ${python.interpreter} -m twisted.trial twisted
   '';
 
+  passthru.tests = {
+    inherit
+      cassandra-driver
+      klein
+      magic-wormhole
+      scrapy
+      treq
+      txaio
+      txamqp
+      txrequests
+      txtorcon
+      thrift;
+    inherit (nixosTests) buildbot matrix-synapse;
+  };
+
   meta = with lib; {
     homepage = "https://github.com/twisted/twisted";
     description = "Twisted, an event-driven networking engine written in Python";
