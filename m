From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] woob: add tests.version
Date: Tue, 21 Mar 2023 15:42:58 +0000
Message-ID: <222370.patch.4d59df09de51@nixpkgs.nixlore.dev>
In-Reply-To: <222370@nixpkgs.nixlore.dev>
References: <222370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222370/commits/4d59df09de5136f5c6ffed8d6ef6b2ad78648cad
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/woob/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
index ee71b7cae4f1..9130ebdd346b 100644
--- a/pkgs/development/python-modules/woob/default.nix
+++ b/pkgs/development/python-modules/woob/default.nix
@@ -23,7 +23,9 @@
 , requests
 , simplejson
 , termcolor
+, testers
 , unidecode
+, woob
 }:
 
 buildPythonPackage rec {
@@ -86,6 +88,11 @@ buildPythonPackage rec {
     "woob"
   ];
 
+  passthru.tests.version = testers.testVersion {
+    package = woob;
+    version = "v${version}";
+  };
+
   meta = with lib; {
     description = "Collection of applications and APIs to interact with websites";
     homepage = "https://woob.tech";
