From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.twisted: add some key reverse dependencies to passthru.tests
Date: Tue, 12 Apr 2022 20:10:57 +0000
Message-ID: <168407.patch.e33ad18ab7ab@nixpkgs.nixlore.dev>
In-Reply-To: <168407@nixpkgs.nixlore.dev>
References: <168407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168407/commits/e33ad18ab7abdaf328e5e85ff77c730be90744c4
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/twisted/default.nix        | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index ea7cca173a17..de2f34eeacdb 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -15,6 +15,19 @@
 , setuptools
 , idna
 , typing-extensions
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
@@ -63,6 +76,21 @@ buildPythonPackage rec {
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
