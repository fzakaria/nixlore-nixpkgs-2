From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cups-brother-mfcl2800dw: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:42:30 +0000
Message-ID: <601565.patch.c93ad2b8518c@nixpkgs.nixlore.dev>
In-Reply-To: <601565@nixpkgs.nixlore.dev>
References: <601565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601565/commits/c93ad2b8518c1dd0c5e0397b34497e9e419d876d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-brother-mfcl2800dw/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cups-brother-mfcl2800dw/package.nix b/pkgs/by-name/cu/cups-brother-mfcl2800dw/package.nix
index 3096053861d7..838bd9f244fb 100644
--- a/pkgs/by-name/cu/cups-brother-mfcl2800dw/package.nix
+++ b/pkgs/by-name/cu/cups-brother-mfcl2800dw/package.nix
@@ -12,6 +12,7 @@
   coreutils,
   gnugrep,
   which,
+  bashNonInteractive,
 }:
 let
   arches = [
@@ -38,7 +39,13 @@ stdenv.mkDerivation {
     makeWrapper
     autoPatchelfHook
   ];
-  buildInputs = [ perl ];
+  buildInputs = [
+    perl
+    bashNonInteractive # Shebang of setupPrintcap
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   dontUnpack = true;
 
