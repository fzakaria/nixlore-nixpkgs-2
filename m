From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.pymilvus: add changelog to meta
Date: Fri, 28 Apr 2023 22:02:58 +0000
Message-ID: <228807.patch.10ee2f485ba6@nixpkgs.nixlore.dev>
In-Reply-To: <228807@nixpkgs.nixlore.dev>
References: <228807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228807/commits/10ee2f485ba687cd48d0555280b1614cbb59af8a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymilvus/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pymilvus/default.nix b/pkgs/development/python-modules/pymilvus/default.nix
index ec1095ff69f7..b137a4d1796f 100644
--- a/pkgs/development/python-modules/pymilvus/default.nix
+++ b/pkgs/development/python-modules/pymilvus/default.nix
@@ -9,6 +9,7 @@
 , mmh3
 , setuptools-scm
 }:
+
 buildPythonPackage rec {
   pname = "pymilvus";
   version = "2.2.6";
@@ -26,14 +27,17 @@ buildPythonPackage rec {
     ujson
     pandas
     mmh3
-  ] ++ lib.optionals stdenv.isLinux [ setuptools-scm ];
+  ] ++ lib.optionals stdenv.isLinux [
+    setuptools-scm
+  ];
 
   doCheck = false;
 
   meta = with lib; {
+    description = "Python SDK for Milvus";
     homepage = "https://github.com/milvus-io/pymilvus";
-    description = "Python SDK for Milvus. ";
+    changelog = "https://github.com/milvus-io/pymilvus/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [happysalada];
+    maintainers = with maintainers; [ happysalada ];
   };
 }
