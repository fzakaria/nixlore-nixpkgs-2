From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.bcrypt: add some packages to passthru.tests
Date: Sun, 28 Aug 2022 20:24:02 +0000
Message-ID: <188700.patch.0804e055836f@nixpkgs.nixlore.dev>
In-Reply-To: <188700@nixpkgs.nixlore.dev>
References: <188700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188700/commits/0804e055836fb7accb928e87169ad2500e7a06a8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bcrypt/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index 708475298dea..6da9c0041760 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -6,6 +6,12 @@
 , pytestCheckHook
 , rustPlatform
 , setuptools-rust
+  # for passthru.tests
+, asyncssh
+, django_4
+, fastapi
+, paramiko
+, twisted
 }:
 
 buildPythonPackage rec {
@@ -49,6 +55,10 @@ buildPythonPackage rec {
     "bcrypt"
   ];
 
+  passthru.tests = {
+    inherit asyncssh django_4 fastapi paramiko twisted;
+  };
+
   meta = with lib; {
     description = "Modern password hashing for your software and your servers";
     homepage = "https://github.com/pyca/bcrypt/";
