From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: fix build
Date: Mon, 27 Feb 2023 00:22:06 +0000
Message-ID: <218537.patch.b083609bdf28@nixpkgs.nixlore.dev>
In-Reply-To: <218537@nixpkgs.nixlore.dev>
References: <218537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218537/commits/b083609bdf2880329fcf3c59096b23b593f226be
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs llvm-config.

Fixes: 5b2f597b116 ("lib.extendDerivation: Fix interaction between output selection and overrideAttrs")
---
 pkgs/applications/science/misc/root/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index cfda819a42ca..800f41fb1a80 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
     lapack
     libxcrypt
     libxml2
-    _llvm_9
+    _llvm_9.dev
     lz4
     xz
     gsl
