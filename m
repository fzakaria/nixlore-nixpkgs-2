From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.swift: install man pages
Date: Fri, 08 Jul 2022 11:55:06 +0000
Message-ID: <180702.patch.4a05028cd674@nixpkgs.nixlore.dev>
In-Reply-To: <180702@nixpkgs.nixlore.dev>
References: <180702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180702/commits/4a05028cd674b710b3912bea43b43cfc584e7601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swift/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/swift/default.nix b/pkgs/development/python-modules/swift/default.nix
index e06e7917be18..6457a4521a40 100644
--- a/pkgs/development/python-modules/swift/default.nix
+++ b/pkgs/development/python-modules/swift/default.nix
@@ -6,6 +6,7 @@
 , eventlet
 , greenlet
 , iana-etc
+, installShellFiles
 , libredirect
 , lxml
 , mock
@@ -35,7 +36,10 @@ buildPythonPackage rec {
     rm test/functional/s3api/{__init__.py,s3_test_client.py}
   '';
 
-  nativeBuildInputs = [ pbr ];
+  nativeBuildInputs = [
+    installShellFiles
+    pbr
+  ];
 
   propagatedBuildInputs = [
     cryptography
@@ -51,6 +55,10 @@ buildPythonPackage rec {
     xattr
   ];
 
+  postInstall = ''
+    installManPage doc/manpages/*
+  '';
+
   checkInputs = [
     boto3
     mock
