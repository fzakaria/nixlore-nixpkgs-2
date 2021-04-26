From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lmdb: 0.9.28 -> 0.9.29
Date: Mon, 26 Apr 2021 20:39:00 +0000
Message-ID: <120785.patch.687563983352@nixpkgs.nixlore.dev>
In-Reply-To: <120785@nixpkgs.nixlore.dev>
References: <120785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120785/commits/687563983352b3b40a59f7fb857e8d843769ee60
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has a fix for https://bugs.openldap.org/show_bug.cgi?id=9461,
thus fixing pythonPackages.lmdb:
https://github.com/jnwatson/py-lmdb/issues/278
---
 pkgs/development/libraries/lmdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/lmdb/default.nix b/pkgs/development/libraries/lmdb/default.nix
index 229e82c323aa..d8d034b04b77 100644
--- a/pkgs/development/libraries/lmdb/default.nix
+++ b/pkgs/development/libraries/lmdb/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "lmdb";
-  version = "0.9.28";
+  version = "0.9.29";
 
   src = fetchgit {
     url = "https://git.openldap.org/openldap/openldap.git";
     rev = "LMDB_${version}";
-    sha256 = "012a8bs49cswsnzw7k4piis5b6dn4by85w7a7mai9i04xcjyy9as";
+    sha256 = "0airps4cd0d91nbgy7hgvifa801snxwxzwxyr6pdv61plsi7h8l3";
   };
 
   postUnpack = "sourceRoot=\${sourceRoot}/libraries/liblmdb";
