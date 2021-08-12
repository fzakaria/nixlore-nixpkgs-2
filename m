From: "Pooya Moradi" <pvonmoradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] uisp: move the directory to pkgs/development/embedded/
Date: Thu, 12 Aug 2021 19:02:36 +0000
Message-ID: <133653.patch.4ed61ca8bcad@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653/commits/4ed61ca8bcad6e4631ece7b892bddb390b0ca82b
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/uisp/default.nix   | 20 ++++++++++++++++++++
 pkgs/development/tools/misc/uisp/default.nix | 20 --------------------
 pkgs/top-level/all-packages.nix              |  2 +-
 3 files changed, 21 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/development/embedded/uisp/default.nix
 delete mode 100644 pkgs/development/tools/misc/uisp/default.nix

diff --git a/pkgs/development/embedded/uisp/default.nix b/pkgs/development/embedded/uisp/default.nix
new file mode 100644
index 000000000000..986a560ff6e8
--- /dev/null
+++ b/pkgs/development/embedded/uisp/default.nix
@@ -0,0 +1,20 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "uisp";
+  version = "20050207";
+
+  src = fetchurl {
+    url = "https://savannah.nongnu.org/download/uisp/uisp-${version}.tar.gz";
+    sha256 = "1bncxp5yxh9r1yrp04vvhfiva8livi1pwic7v8xj99q09zrwahvw";
+  };
+
+  NIX_CFLAGS_COMPILE = "-Wno-error";
+
+  meta = {
+    description = "Tool for AVR microcontrollers which can interface to many hardware in-system programmers";
+    license = lib.licenses.gpl2;
+    homepage = "https://savannah.nongnu.org/projects/uisp";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/misc/uisp/default.nix b/pkgs/development/tools/misc/uisp/default.nix
deleted file mode 100644
index 986a560ff6e8..000000000000
--- a/pkgs/development/tools/misc/uisp/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ lib, stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  pname = "uisp";
-  version = "20050207";
-
-  src = fetchurl {
-    url = "https://savannah.nongnu.org/download/uisp/uisp-${version}.tar.gz";
-    sha256 = "1bncxp5yxh9r1yrp04vvhfiva8livi1pwic7v8xj99q09zrwahvw";
-  };
-
-  NIX_CFLAGS_COMPILE = "-Wno-error";
-
-  meta = {
-    description = "Tool for AVR microcontrollers which can interface to many hardware in-system programmers";
-    license = lib.licenses.gpl2;
-    homepage = "https://savannah.nongnu.org/projects/uisp";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 422386212971..6eaa1b778ac9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14596,7 +14596,7 @@ with pkgs;
     boost = boost17x;
   };
 
-  uisp = callPackage ../development/tools/misc/uisp { };
+  uisp = callPackage ../development/embedded/uisp { };
 
   uncrustify = callPackage ../development/tools/misc/uncrustify { };
 
