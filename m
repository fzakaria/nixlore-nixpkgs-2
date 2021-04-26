From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.lmdb: don't depend on ludios_wpull
Date: Mon, 26 Apr 2021 20:38:58 +0000
Message-ID: <120785.patch.cead5384d87d@nixpkgs.nixlore.dev>
In-Reply-To: <120785@nixpkgs.nixlore.dev>
References: <120785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120785/commits/cead5384d87d4f702034c468c03624354e025cfe
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes no sense and yet was added in 65eccfad5d32328d12cf8b42d02560905a8c9bae

This was breaking the build of python3Packages.lmdb because ludios_wpull does not
build on 3.8, only 3.7.
---
 pkgs/development/python-modules/lmdb/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/lmdb/default.nix b/pkgs/development/python-modules/lmdb/default.nix
index fc7748765f31..6980ddcb010a 100644
--- a/pkgs/development/python-modules/lmdb/default.nix
+++ b/pkgs/development/python-modules/lmdb/default.nix
@@ -4,7 +4,6 @@
 , pytestCheckHook
 , cffi
 , lmdb
-, ludios_wpull
 }:
 
 buildPythonPackage rec {
@@ -18,8 +17,6 @@ buildPythonPackage rec {
 
   buildInputs = [ lmdb ];
 
-  propogatedBuildInputs = [ ludios_wpull ];
-
   checkInputs = [ cffi pytestCheckHook ];
 
   LMDB_FORCE_SYSTEM=1;
