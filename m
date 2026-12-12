From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bupc: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:53:46 +0000
Message-ID: <601505.patch.7a6a44e7d042@nixpkgs.nixlore.dev>
In-Reply-To: <601505@nixpkgs.nixlore.dev>
References: <601505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601505/commits/7a6a44e7d042b21cfd07b146e6cc3f0165f573b9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bupc/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/bupc/package.nix b/pkgs/by-name/bu/bupc/package.nix
index 076bb33a15c7..41c7c9166874 100644
--- a/pkgs/by-name/bu/bupc/package.nix
+++ b/pkgs/by-name/bu/bupc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   perl,
   coreutils,
 }:
@@ -25,7 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
   # Used during the configure phase
   env.ENVCMD = "${coreutils}/bin/env";
 
-  buildInputs = [ perl ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    perl # Runs multiconf.pl in configure
+  ];
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of upcc, upcrun and other scripts
+    perl
+  ];
 
   meta = {
     description = "Compiler for the Berkely Unified Parallel C language";
