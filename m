From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/python-ldap/default.nix
Date: Mon, 14 Nov 2022 14:46:28 +0000
Message-ID: <201190.patch.34cbd7bf13ee@nixpkgs.nixlore.dev>
In-Reply-To: <201190@nixpkgs.nixlore.dev>
References: <201190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201190/commits/34cbd7bf13eec48b11f08bc48862dc4af988488b
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/development/python-modules/python-ldap/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
index 592a3ac92a3a..f8844c5eaec7 100644
--- a/pkgs/development/python-modules/python-ldap/default.nix
+++ b/pkgs/development/python-modules/python-ldap/default.nix
@@ -46,7 +46,8 @@ buildPythonPackage rec {
   '';
 
   disabledTests = [
-    "test_tls_ext_noca" # fails with openssl 3
+    # https://github.com/python-ldap/python-ldap/issues/501
+    "test_tls_ext_noca"
   ];
 
   doCheck = !stdenv.isDarwin;
