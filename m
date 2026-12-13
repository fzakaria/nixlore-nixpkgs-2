From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] restate: fix build with system libraries
Date: Sun, 13 Dec 2026 17:54:07 +0000
Message-ID: <601949.patch.6a84399a3aa4@nixpkgs.nixlore.dev>
In-Reply-To: <601949@nixpkgs.nixlore.dev>
References: <601949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601949/commits/6a84399a3aa4ca47549f009381f7f29844a1134b
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restate/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
index cdd6c09440b3..a29ae7656ada 100644
--- a/pkgs/by-name/re/restate/package.nix
+++ b/pkgs/by-name/re/restate/package.nix
@@ -8,13 +8,16 @@
   # nativeBuildInputs
   cmake,
   darwin,
-  openssl,
   perl,
   pkg-config,
 
   # buildInputs
+  aws-lc,
+  openssl,
   rdkafka,
   rust-jemalloc-sys-unprefixed,
+  zlib,
+  zstd,
 
   # tests
   cacert,
@@ -94,7 +97,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    openssl
     perl
     pkg-config
     rustPlatform.bindgenHook
@@ -105,9 +107,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
+    openssl
     rdkafka
     # tikv-jemalloc-sys's vendored jemalloc configure breaks under gcc 15.
     rust-jemalloc-sys-unprefixed
+    zlib
+    zstd
   ];
 
   nativeCheckInputs = [
