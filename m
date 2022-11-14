From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.ldap: disable failing test
Date: Mon, 14 Nov 2022 14:46:27 +0000
Message-ID: <201190.patch.1af3d365605d@nixpkgs.nixlore.dev>
In-Reply-To: <201190@nixpkgs.nixlore.dev>
References: <201190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201190/commits/1af3d365605dccc8ff0a67849933f3c6642a9ff1
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-ldap/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
index 7b3c2bdbc0ba..592a3ac92a3a 100644
--- a/pkgs/development/python-modules/python-ldap/default.nix
+++ b/pkgs/development/python-modules/python-ldap/default.nix
@@ -45,6 +45,10 @@ buildPythonPackage rec {
     export SCHEMA="${openldap}/etc/schema"
   '';
 
+  disabledTests = [
+    "test_tls_ext_noca" # fails with openssl 3
+  ];
+
   doCheck = !stdenv.isDarwin;
 
   meta = with lib; {
