From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] liblapack: fix improper prefix usage
Date: Sun, 06 Aug 2023 07:30:52 +0000
Message-ID: <247474.patch.0e4c24d80063@nixpkgs.nixlore.dev>
In-Reply-To: <247474@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474/commits/0e4c24d80063c211e24dd089ffd0c5a9eef7fde3
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/liblapack/default.nix          | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/science/math/liblapack/default.nix b/pkgs/development/libraries/science/math/liblapack/default.nix
index 3bf16057f835..fe9285fafb53 100644
--- a/pkgs/development/libraries/science/math/liblapack/default.nix
+++ b/pkgs/development/libraries/science/math/liblapack/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , gfortran
 , cmake
 , shared ? true
@@ -20,6 +21,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-AYD78u70y8cY19hmM/aDjQEzxO8u9lPWhCFxRe5cqXI=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/Reference-LAPACK/lapack/pull/893/commits/d5ba059159758313d793e3e61d4142b1f79f61c9.patch";
+      hash = "sha256-YWZhdj1GBcvOKXGAwAvEiRZ4qgfDvluPtW7gH0k/EY0=";
+    })
+  ];
+
   nativeBuildInputs = [ gfortran cmake ];
 
   # Configure stage fails on aarch64-darwin otherwise, due to either clang 11 or gfortran 10.
