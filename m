From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openblas: fix seg fault on some architectures
Date: Wed, 11 Nov 2020 01:46:53 +0000
Message-ID: <103379.patch.cfa47a3927c1@nixpkgs.nixlore.dev>
In-Reply-To: <103379@nixpkgs.nixlore.dev>
References: <103379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103379/commits/cfa47a3927c1266a93673c230bf200bd799c8f8b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/openblas/default.nix       | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index d670a40f321d..0e0b0eacef98 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, perl, which
+{ stdenv, fetchFromGitHub, perl, which, fetchpatch
 # Most packages depending on openblas expect integer width to match
 # pointer width, but some expect to use 32-bit integers always
 # (for compatibility with reference BLAS).
@@ -134,6 +134,15 @@ stdenv.mkDerivation rec {
     "relro" "bindnow"
   ];
 
+  patches = [
+    (fetchpatch {
+      # still a PR, fix seg fault crashes on some architectures
+      name = "revert-lazily-reinit-thread-after-fork";
+      url = "https://github.com/xianyi/OpenBLAS/commit/7c71f9448fb78dd36d7a8a0742c67b1a01a27d81.patch";
+      sha256 = "1kqmywa14b1rxni277n6kc05pvcfyalvqraz1016mr00x2pnp3sy";
+    })
+  ];
+
   nativeBuildInputs = [
     perl
     which
