From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.twisted: add some key reverse dependencies to passthru.tests
Date: Sat, 28 May 2022 15:31:08 +0000
Message-ID: <175150.patch.06737d2879bd@nixpkgs.nixlore.dev>
In-Reply-To: <175150@nixpkgs.nixlore.dev>
References: <175150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175150/commits/06737d2879bd33a65540ebd69431e457e92fe075
X-GitHub-Login: vcunat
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
