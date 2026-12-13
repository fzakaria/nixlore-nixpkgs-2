From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cups-brother-hll2340dw: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:08:57 +0000
Message-ID: <601771.patch.7e8c50cc7ee3@nixpkgs.nixlore.dev>
In-Reply-To: <601771@nixpkgs.nixlore.dev>
References: <601771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601771/commits/7e8c50cc7ee374dbd33b249bd2b3c55f219b24d9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/hll2340dw/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/cups/drivers/hll2340dw/default.nix b/pkgs/misc/cups/drivers/hll2340dw/default.nix
index 77b52504a242..8360debf0e1a 100644
--- a/pkgs/misc/cups/drivers/hll2340dw/default.nix
+++ b/pkgs/misc/cups/drivers/hll2340dw/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchurl,
   cups,
   dpkg,
@@ -32,12 +33,18 @@ stdenv.mkDerivation {
   pname = "cups-brother-hll2340dw";
   inherit version;
 
-  nativeBuildInputs = [ makeWrapper ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+  ];
   buildInputs = [
     cups
     ghostscript
-    dpkg
     a2ps
+    bashNonInteractive # Shebang of setupPrintcap
   ];
 
   dontUnpack = true;
