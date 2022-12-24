From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/54] python3Packages.twisted: add some key reverse dependencies to passthru.tests
Date: Sat, 24 Dec 2022 16:29:28 +0000
Message-ID: <207588.patch.30ebc6e34802@nixpkgs.nixlore.dev>
In-Reply-To: <207588@nixpkgs.nixlore.dev>
References: <207588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207588/commits/30ebc6e34802abcf5f8af2c2e02b89f6ac9348b8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 06737d2879bd33a65540ebd69431e457e92fe075)
---
 .../python-modules/twisted/default.nix        | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index 54b9dc4d7946..f9aaf830392b 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -24,6 +24,19 @@
 , h2
 , priority
 , contextvars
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
   pname = "Twisted";
@@ -76,6 +89,21 @@ buildPythonPackage rec {
   # Tests require network
   doCheck = false;
 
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
