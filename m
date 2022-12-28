From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psol: combine into one file
Date: Wed, 28 Dec 2022 22:42:06 +0000
Message-ID: <208164.patch.2087e7e67b05@nixpkgs.nixlore.dev>
In-Reply-To: <208164@nixpkgs.nixlore.dev>
References: <208164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208164/commits/2087e7e67b05a7065de53b47a50dfbdb1282e528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/psol/default.nix | 20 +++++++++++++++++---
 pkgs/development/libraries/psol/generic.nix | 17 -----------------
 2 files changed, 17 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/development/libraries/psol/generic.nix

diff --git a/pkgs/development/libraries/psol/default.nix b/pkgs/development/libraries/psol/default.nix
index 270c24dc01f4..6bbe426fb544 100644
--- a/pkgs/development/libraries/psol/default.nix
+++ b/pkgs/development/libraries/psol/default.nix
@@ -1,5 +1,19 @@
-{ callPackage }:
-callPackage ./generic.nix {} {
+{ fetchzip, lib }:
+
+fetchzip rec {
+  pname = "psol";
   version = "1.13.35.2"; # Latest stable, 2018-02-05
-  sha256  = "0xi2srf9gx0x2sz9r45zb35k2n0iv457if1lqzvbanls3f935cmr";
+
+  url = "https://dl.google.com/dl/page-speed/psol/${version}-x64.tar.gz";
+  sha256 = "0xi2srf9gx0x2sz9r45zb35k2n0iv457if1lqzvbanls3f935cmr";
+
+  meta = with lib; {
+    description = "PageSpeed Optimization Libraries";
+    homepage = "https://developers.google.com/speed/pagespeed/psol";
+    license = licenses.asl20;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    # WARNING: This only works with Linux because the pre-built PSOL binary is only supplied for Linux.
+    # TODO: Build PSOL from source to support more platforms.
+    platforms = platforms.linux;
+  };
 }
diff --git a/pkgs/development/libraries/psol/generic.nix b/pkgs/development/libraries/psol/generic.nix
deleted file mode 100644
index 8f312fe9dbc8..000000000000
--- a/pkgs/development/libraries/psol/generic.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ fetchzip, lib }:
-{ version, sha256 }:
-{ inherit version; } // fetchzip {
-  inherit sha256;
-  name   = "psol-${version}";
-  url    = "https://dl.google.com/dl/page-speed/psol/${version}-x64.tar.gz";
-
-  meta = {
-    description = "PageSpeed Optimization Libraries";
-    homepage    = "https://developers.google.com/speed/pagespeed/psol";
-    license     = lib.licenses.asl20;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    # WARNING: This only works with Linux because the pre-built PSOL binary is only supplied for Linux.
-    # TODO: Build PSOL from source to support more platforms.
-    platforms   = lib.platforms.linux;
-  };
-}
