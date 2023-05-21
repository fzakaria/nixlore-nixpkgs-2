From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xone: fix kernel 6.3 compatibility
Date: Sun, 21 May 2023 12:16:19 +0000
Message-ID: <233222.patch.e413b929e7e0@nixpkgs.nixlore.dev>
In-Reply-To: <233222@nixpkgs.nixlore.dev>
References: <233222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233222/commits/e413b929e7e0f886a6c8659b8ec127aeed086134
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xone/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
index 71bafb7abd9b..da0ae54e560f 100644
--- a/pkgs/os-specific/linux/xone/default.nix
+++ b/pkgs/os-specific/linux/xone/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, kernel, fetchurl }:
+{ stdenv, lib, fetchFromGitHub, kernel, fetchurl, fetchpatch }:
 
 stdenv.mkDerivation rec {
   pname = "xone";
@@ -11,6 +11,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-h+j4xCV9R6hp9trsv1NByh9m0UBafOz42ZuYUjclILE=";
   };
 
+  patches = [
+    # Fix build on kernel 6.3
+    (fetchpatch {
+      name = "kernel-6.3.patch";
+      url = "https://github.com/medusalix/xone/commit/bbf0dcc484c3f5611f4e375da43e0e0ef08f3d18.patch";
+      hash = "sha256-A2OzRRk4XT++rS6k6EIyiPy/LJptvVRUxoP7CIGrPWU=";
+    })
+  ];
+
   setSourceRoot = ''
     export sourceRoot=$(pwd)/source
   '';
