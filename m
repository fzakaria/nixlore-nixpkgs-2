From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surrealdb: fix build with system zstd and jemalloc
Date: Sun, 13 Dec 2026 15:52:41 +0000
Message-ID: <601904.patch.6dd1ae601e7b@nixpkgs.nixlore.dev>
In-Reply-To: <601904@nixpkgs.nixlore.dev>
References: <601904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601904/commits/6dd1ae601e7b882af709684bb93b548fdd5bc15e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca0c41cb415558be466100bdd7ea1db592be5f5b)
---
 pkgs/by-name/su/surrealdb/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index 9d0662d48103..f12ebd200af6 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -5,7 +5,9 @@
   pkg-config,
   openssl,
   rocksdb,
+  rust-jemalloc-sys,
   testers,
+  zstd,
   protobuf,
   backend ? "rocksdb",
 }:
@@ -65,6 +67,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    rust-jemalloc-sys
+    zstd
   ];
 
   doCheck = false;
