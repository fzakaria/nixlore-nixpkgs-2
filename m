From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgsMusl.connman: fix hash for patch
Date: Thu, 14 Sep 2023 11:59:30 +0000
Message-ID: <255103.patch.90b23c45d005@nixpkgs.nixlore.dev>
In-Reply-To: <255103@nixpkgs.nixlore.dev>
References: <255103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255103/commits/90b23c45d0059c30bb8e6aec87fd4437f6c6bf4d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash was changed despite the patch not changing at all.
Switch back to the hash we had before, but in SRI format.

Fixes: 774c20b68467 ("connman: 1.41 -> 1.42")
---
 pkgs/tools/networking/connman/connman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/connman/connman/default.nix b/pkgs/tools/networking/connman/connman/default.nix
index abb6edc741e4..385ff434e7c1 100644
--- a/pkgs/tools/networking/connman/connman/default.nix
+++ b/pkgs/tools/networking/connman/connman/default.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     # Fix Musl build by avoiding a Glibc-only API.
     (fetchpatch {
       url = "https://git.alpinelinux.org/aports/plain/community/connman/libresolv.patch?id=e393ea84386878cbde3cccadd36a30396e357d1e";
-      hash = "sha256-7Q1bp8rD/gGVYUqnIXqjr9vypR8jlC926p3KYWl9kLw=";
+      hash = "sha256-gzQUkUEunqTuSE78K0Ujvre/rx1KP1igQKy3e2i14s0=";
     })
   ];
 
