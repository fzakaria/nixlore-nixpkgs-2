From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libcifpp: 5.0.8 -> 5.1.0.1
Date: Thu, 01 Jun 2023 04:25:31 +0000
Message-ID: <235322.patch.8544e240d8eb@nixpkgs.nixlore.dev>
In-Reply-To: <235322@nixpkgs.nixlore.dev>
References: <235322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235322/commits/8544e240d8eb06b00250650fb6858df4c49d4fbf
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PDB-REDO/libcifpp/compare/v5.0.8...v5.1.0.1
---
 pkgs/development/libraries/libcifpp/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libcifpp/default.nix b/pkgs/development/libraries/libcifpp/default.nix
index 005705846e56..f3b61b64d024 100644
--- a/pkgs/development/libraries/libcifpp/default.nix
+++ b/pkgs/development/libraries/libcifpp/default.nix
@@ -1,22 +1,30 @@
-{ lib, stdenv, fetchFromGitHub, boost, cmake, zlib }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, boost, cmake, zlib, eigen }:
 
 stdenv.mkDerivation rec {
   pname = "libcifpp";
-  version = "5.0.8";
+  version = "5.1.0.1";
 
   src = fetchFromGitHub {
     owner = "PDB-REDO";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-KJGcopGhCWSl+ElG3BPJjBf/kvYJowOHxto6Ci1IMco=";
+    hash = "sha256-fAH7FIgJuitPUoacLnLs8uf9di5iM0c/2WHZqVjJOUE=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "add-include-compare.patch";
+      url = "https://github.com/PDB-REDO/libcifpp/commit/676c0c8dc87437e2096718fd8c0750b995e174ba.patch";
+      hash = "sha256-fbA4fgiTY93+hFct+BQuHF7uv2nG7D9PljQxq1CkReU=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   # disable network access
   cmakeFlags = [ "-DCIFPP_DOWNLOAD_CCD=OFF" ];
 
-  buildInputs = [ boost zlib ];
+  buildInputs = [ boost zlib eigen ];
 
   meta = with lib; {
     description = "Manipulate mmCIF and PDB files";
