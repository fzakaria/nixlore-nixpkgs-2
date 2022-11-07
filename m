From: "Moinak Bhattacharyya" <moinakb001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix warning about truncating conversion when compiling with AVX support in libxcrypt
Date: Mon, 07 Nov 2022 10:21:50 +0000
Message-ID: <200003.patch.f12cd76724a0@nixpkgs.nixlore.dev>
In-Reply-To: <200003@nixpkgs.nixlore.dev>
References: <200003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200003/commits/f12cd76724a0b3b19fc920a76468f5ebd208aa33
X-GitHub-Login: moinakb001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-warning-about-truncating-conversion.patch | 25 +++++++++++++++++++
 .../libraries/libxcrypt/default.nix           |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/libxcrypt/0001-Fix-warning-about-truncating-conversion.patch

diff --git a/pkgs/development/libraries/libxcrypt/0001-Fix-warning-about-truncating-conversion.patch b/pkgs/development/libraries/libxcrypt/0001-Fix-warning-about-truncating-conversion.patch
new file mode 100644
index 000000000000..aa6278fa2cc7
--- /dev/null
+++ b/pkgs/development/libraries/libxcrypt/0001-Fix-warning-about-truncating-conversion.patch
@@ -0,0 +1,25 @@
+From 239664bf18fc2bc093d8dbaa1fb0a0307651897f Mon Sep 17 00:00:00 2001
+From: Moinak Bhattacharyya <moinakb001@gmail.com>
+Date: Mon, 7 Nov 2022 03:40:23 -0600
+Subject: [PATCH] Fix warning about truncating conversion
+
+---
+ lib/alg-yescrypt-opt.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/alg-yescrypt-opt.c b/lib/alg-yescrypt-opt.c
+index 60a6ccd..dacc73b 100644
+--- a/lib/alg-yescrypt-opt.c
++++ b/lib/alg-yescrypt-opt.c
+@@ -514,7 +514,7 @@ static volatile uint64_t Smask2var = Smask2;
+ #define PWXFORM_SIMD(X) { \
+ 	uint64_t x; \
+ 	FORCE_REGALLOC_1 \
+-	uint32_t lo = x = EXTRACT64(X) & Smask2reg; \
++	uint32_t lo = (uint32_t)(x = EXTRACT64(X) & Smask2reg); \
+ 	FORCE_REGALLOC_2 \
+ 	uint32_t hi = x >> 32; \
+ 	X = _mm_mul_epu32(HI32(X), X); \
+-- 
+2.38.1
+
diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index db5f5026f2c1..465a4d394ec1 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
     inherit (nixosTests) login shadow;
   };
 
+  patches = [ ./0001-Fix-warning-about-truncating-conversion.patch ];
+
   meta = with lib; {
     description = "Extended crypt library for descrypt, md5crypt, bcrypt, and others";
     homepage = "https://github.com/besser82/libxcrypt/";
