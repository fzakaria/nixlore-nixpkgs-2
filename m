From: =?utf-8?q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: Fix parallel build error
Date: Thu, 02 Jun 2022 19:51:43 +0000
Message-ID: <175994.patch.7580c6652724@nixpkgs.nixlore.dev>
In-Reply-To: <175994@nixpkgs.nixlore.dev>
References: <175994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175994/commits/7580c66527247cdca8d7cab4e6c8119ee8aa74ff
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openldap build failed due to missing object files. Apply the upstream
patch to fix dependencies in Makefile.

Fixes https://github.com/NixOS/nixpkgs/issues/175626
---
 pkgs/development/libraries/openldap/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index 1f7bbb41c36e..52460c343897 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -10,6 +10,7 @@
 , libtool
 , openssl
 , systemdMinimal
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -31,6 +32,13 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/openldap/openldap/commit/d7c0417bcfba5400c0be2ce83eaf43ec97c97edd.patch";
+      sha256 = "sha256-l7b17j8Cm7zMotq7wBoNRNCaQgdoNAvf4h7XJ+Q1Le4=";
+    })
+  ];
+
   nativeBuildInputs = [
     groff
   ];
