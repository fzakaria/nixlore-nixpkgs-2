From: "Wanja Zaeske" <wanja.zaeske@dlr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove non-existing `dateutil` dependency from django-scim2
Date: Mon, 02 Jan 2023 09:47:59 +0000
Message-ID: <208726.patch.516069635871@nixpkgs.nixlore.dev>
In-Reply-To: <208726@nixpkgs.nixlore.dev>
References: <208726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208726/commits/5160696358713db481ef7ba3bbe2978f99cf9140
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The term `dateutil` doesn't occur in the package's source code at all, thus
this dependency was removed at some point. Also renames the `ldap` dep to
`ldap3`.
---
 pkgs/development/python-modules/django-scim2/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-scim2/default.nix b/pkgs/development/python-modules/django-scim2/default.nix
index 041030a23259..e33bd7525da5 100644
--- a/pkgs/development/python-modules/django-scim2/default.nix
+++ b/pkgs/development/python-modules/django-scim2/default.nix
@@ -4,10 +4,9 @@
 
 # propagates
 , django
-, dateutil
 , scim2-filter-parser
 , gssapi
-, ldap
+, ldap3
 , sssd
 
 # tests
@@ -28,10 +27,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     django
-    dateutil
     scim2-filter-parser
     gssapi
-    ldap
+    ldap3
     sssd
   ];
 
