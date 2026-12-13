From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cups-brother-mfcl2750dw: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:12:00 +0000
Message-ID: <601773.patch.ba88586db6c1@nixpkgs.nixlore.dev>
In-Reply-To: <601773@nixpkgs.nixlore.dev>
References: <601773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601773/commits/ba88586db6c1469b6ee8dd8755845cf36078ee30
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-brother-mfcl2750dw/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cups-brother-mfcl2750dw/package.nix b/pkgs/by-name/cu/cups-brother-mfcl2750dw/package.nix
index 834a3f93299f..9211c9eb0a7c 100644
--- a/pkgs/by-name/cu/cups-brother-mfcl2750dw/package.nix
+++ b/pkgs/by-name/cu/cups-brother-mfcl2750dw/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   dpkg,
   autoPatchelfHook,
   makeWrapper,
@@ -35,12 +36,18 @@ stdenv.mkDerivation rec {
   pname = "cups-brother-mfcl2750dw";
   version = "4.0.0-1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     dpkg
     makeWrapper
     autoPatchelfHook
   ];
-  buildInputs = [ perl ];
+  buildInputs = [
+    bashNonInteractive # Shebang of setupPrintcap
+    perl
+  ];
 
   dontUnpack = true;
 
