From: "Geoff Norton" <geoff.norton@sony.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [riscv] Fix compilation error of libjxl 0.8.1 on riscv
Date: Tue, 28 Mar 2023 23:33:42 +0000
Message-ID: <223662.patch.b942b4b53477@nixpkgs.nixlore.dev>
In-Reply-To: <223662@nixpkgs.nixlore.dev>
References: <223662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223662/commits/b942b4b53477d0e1424626ffa612b208bc606d41
X-GitHub-Login: kangaroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libjxl/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libjxl/default.nix b/pkgs/development/libraries/libjxl/default.nix
index 7dc0ae5b8ce2..7a87a4ef7055 100644
--- a/pkgs/development/libraries/libjxl/default.nix
+++ b/pkgs/development/libraries/libjxl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub
+{ stdenv, lib, fetchFromGitHub, fetchpatch
 , brotli
 , cmake
 , giflib
@@ -33,6 +33,14 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  # v0.8.1 of libjxl for riscv64 is currently broken https://github.com/libjxl/libjxl/pull/2211
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/libjxl/libjxl/commit/22d12d74e7bc56b09cfb1973aa89ec8d714fa3fc.diff";
+      hash = "sha256-X4fbYTMS+kHfZRbeGzSdBW5jQKw8UN44FEyFRUtw0qo=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     gtest
