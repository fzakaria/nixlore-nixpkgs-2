From: "peter woodman" <peter@shortbus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f2fs-tools: 1.16.0 -> 1.17.0
Date: Sun, 13 Dec 2026 21:56:59 +0000
Message-ID: <602066.patch.faace3ce9da5@nixpkgs.nixlore.dev>
In-Reply-To: <602066@nixpkgs.nixlore.dev>
References: <602066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602066/commits/faace3ce9da5e488b227e83d3c0cedf795a73642
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f2/f2fs-tools/package.nix | 20 +++-----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/f2/f2fs-tools/package.nix b/pkgs/by-name/f2/f2fs-tools/package.nix
index d8e876fdaf6d..fc9bdb5d0c2e 100644
--- a/pkgs/by-name/f2/f2fs-tools/package.nix
+++ b/pkgs/by-name/f2/f2fs-tools/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchzip,
-  fetchpatch,
   autoreconfHook,
   libselinux,
   libuuid,
@@ -13,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "f2fs-tools";
-  version = "1.16.0";
+  version = "1.17.0";
 
   src = fetchzip {
-    url = "https://git.kernel.org/pub/scm/linux/kernel/git/jaegeuk/f2fs-tools.git/snapshot/f2fs-tools-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-zNG1F//+BTBzlEc6qNVixyuCB6PMZD5Kf8pVK0ePYiA=";
+    url = "https://git.kernel.org/pub/scm/linux/kernel/git/jaegeuk/f2fs-tools.git/snapshot/f2fs-tools-${finalAttrs.version}.tar.gz";
+    hash = "sha256-nqQH+XYlkPljwdzZQxdE8Cn2Wguscy4VHcm9V1rN0KA=";
   };
 
   nativeBuildInputs = [
@@ -33,19 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./f2fs-tools-cross-fix.patch
-
-    (fetchpatch {
-      name = "lfs64.patch";
-      url = "https://git.kernel.org/pub/scm/linux/kernel/git/jaegeuk/f2fs-tools.git/patch/?id=b15b6cc56ac7764be17acbdbf96448f388992adc";
-      hash = "sha256-9XrNf9MMMDGOsuP3DvUhm30Sa2xICDtXbUIvM/TP35o=";
-    })
-
-    # Fix the build against C23 compilers (like gcc-15):
-    (fetchpatch {
-      name = "c23.patch";
-      url = "https://git.kernel.org/pub/scm/linux/kernel/git/jaegeuk/f2fs-tools.git/patch/?id=6617d15a660becc23825007ab3fc2d270b5b250f";
-      hash = "sha256-XgceNqwCDa5m9CJTQCmjfiDhZ7x/rO+UiBZwrovgywA=";
-    })
   ];
 
   outputs = [
