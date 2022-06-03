From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlformat_0_22_4: init
Date: Fri, 03 Jun 2022 15:38:07 +0000
Message-ID: <176130.patch.666ae2cd97f2@nixpkgs.nixlore.dev>
In-Reply-To: <176130@nixpkgs.nixlore.dev>
References: <176130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176130/commits/666ae2cd97f24536621e43d0037b9ffaf6d63937
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the newest release of ocamlformat.

janePackages is changed to expose older versions:
- The 0.15 version of JaneStreet packages has been released a while ago
  and might be added to nixpkgs soon.
- The newest version of ocamlformat is compatible with old and new
  janePackages.
- The older versions of ocamlformat require janePackages <= 0.14.
---
 .../tools/ocaml/ocamlformat/default.nix       |  6 +-
 .../tools/ocaml/ocamlformat/generic.nix       |  7 +-
 pkgs/top-level/all-packages.nix               |  3 +-
 pkgs/top-level/ocaml-packages.nix             | 69 +++++++++++--------
 4 files changed, 51 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocamlformat/default.nix b/pkgs/development/tools/ocaml/ocamlformat/default.nix
index 5847f18ba3d9..c6e4891303f0 100644
--- a/pkgs/development/tools/ocaml/ocamlformat/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlformat/default.nix
@@ -72,5 +72,9 @@ rec {
     version = "0.21.0";
   };
 
-  ocamlformat = ocamlformat_0_21_0;
+  ocamlformat_0_22_4 = mkOCamlformat {
+    version = "0.22.4";
+  };
+
+  ocamlformat = ocamlformat_0_22_4;
 }
diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
index 7eee57e9abcc..0476e038d88c 100644
--- a/pkgs/development/tools/ocaml/ocamlformat/generic.nix
+++ b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
@@ -26,6 +26,7 @@ let src =
       "0.20.0" = "sha256-JtmNCgwjbCyUE4bWqdH5Nc2YSit+rekwS43DcviIfgk=";
       "0.20.1" = "sha256-fTpRZFQW+ngoc0T6A69reEUAZ6GmHkeQvxspd5zRAjU=";
       "0.21.0" = "sha256-KhgX9rxYH/DM6fCqloe4l7AnJuKrdXSe6Y1XY3BXMy0=";
+      "0.22.4" = "sha256-61TeK4GsfMLmjYGn3ICzkagbc3/Po++Wnqkb2tbJwGA=";
     }."${version}";
   };
   ocamlPackages =
@@ -60,7 +61,6 @@ buildDunePackage {
   buildInputs =
     if lib.versionAtLeast version "0.20.0"
     then [
-      base
       (if lib.versionAtLeast version "0.21.0" then cmdliner_1_1 else cmdliner_1_0)
       dune-build-info
       either
@@ -72,10 +72,13 @@ buildDunePackage {
       ocp-indent
       (if version == "0.20.0" then odoc-parser.override { version = "0.9.0"; } else odoc-parser)
       re
-      stdio
       uuseg
       uutf
     ]
+    ++ (if lib.versionAtLeast version "0.22.0"
+        then [ base stdio ] # No constraint on janestreet version
+        else with janeStreet_0_14; [ base stdio ])
+    ++ (if lib.versionAtLeast version "0.22.0" then [ csexp ] else [])
     else if lib.versionAtLeast version "0.19.0"
     then [
       base
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60e4de34f5d8..d400bbe523d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13571,7 +13571,8 @@ with pkgs;
     ocamlformat_0_11_0 ocamlformat_0_12 ocamlformat_0_13_0 ocamlformat_0_14_0
     ocamlformat_0_14_1 ocamlformat_0_14_2 ocamlformat_0_14_3 ocamlformat_0_15_0
     ocamlformat_0_15_1 ocamlformat_0_16_0 ocamlformat_0_17_0 ocamlformat_0_18_0
-    ocamlformat_0_19_0 ocamlformat_0_20_0 ocamlformat_0_20_1 ocamlformat_0_21_0;
+    ocamlformat_0_19_0 ocamlformat_0_20_0 ocamlformat_0_20_1 ocamlformat_0_21_0
+    ocamlformat_0_22_4;
 
   orc = callPackage ../development/compilers/orc { };
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3bbfd736f7f0..5a4b42476977 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1,11 +1,44 @@
 { lib, newScope, pkgs, config }:
 
 let
-  liftJaneStreet = self: super: super.janeStreet // super;
-
   mkOcamlPackages = ocaml:
     (lib.makeScope newScope (self: with self;
-  {
+  let
+    janeStreet =
+      if lib.versionOlder "4.08" ocaml.version
+      then janeStreet_0_14
+      else if lib.versionOlder "4.07" ocaml.version
+      then janeStreet_0_12
+      else import ../development/ocaml-modules/janestreet {
+        self = self // {
+          ppxlib = ppxlib.override { version = "0.8.1"; };
+        };
+        inherit (pkgs) openssl;
+      };
+
+    janePackage_0_14 = callPackage ../development/ocaml-modules/janestreet/janePackage_0_14.nix {};
+
+    janePackage_0_12 = callPackage ../development/ocaml-modules/janestreet/janePackage_0_12.nix {};
+
+    janePackage_0_11 = callPackage ../development/ocaml-modules/janestreet/janePackage.nix {};
+
+    janeStreet_0_14 = import ../development/ocaml-modules/janestreet/0.14.nix {
+      self = self // {
+        janePackage = janePackage_0_14;
+      };
+      inherit (pkgs) fetchpatch lib openssl zstd;
+    };
+
+    janeStreet_0_12 = import ../development/ocaml-modules/janestreet/0.12.nix {
+      self = self // {
+        janePackage = janePackage_0_12;
+        ppxlib = ppxlib.override { version = "0.8.1"; };
+      };
+      inherit (pkgs) openssl;
+    };
+
+  in
+  janeStreet // {
     inherit ocaml;
 
     # Libs
@@ -1473,32 +1506,8 @@ let
 
     # Jane Street
 
-    janePackage =
-      if lib.versionOlder "4.08" ocaml.version
-      then callPackage ../development/ocaml-modules/janestreet/janePackage_0_14.nix {}
-      else if lib.versionOlder "4.07" ocaml.version
-      then callPackage ../development/ocaml-modules/janestreet/janePackage_0_12.nix {}
-      else callPackage ../development/ocaml-modules/janestreet/janePackage.nix {};
-
-    janeStreet =
-    if lib.versionOlder "4.08" ocaml.version
-    then import ../development/ocaml-modules/janestreet/0.14.nix {
-      inherit self;
-      inherit (pkgs) fetchpatch lib openssl zstd;
-    }
-    else if lib.versionOlder "4.07" ocaml.version
-    then import ../development/ocaml-modules/janestreet/0.12.nix {
-      self = self // {
-        ppxlib = ppxlib.override { version = "0.8.1"; };
-      };
-      inherit (pkgs) openssl;
-    }
-    else import ../development/ocaml-modules/janestreet {
-      self = self // {
-        ppxlib = ppxlib.override { version = "0.8.1"; };
-      };
-      inherit (pkgs) openssl;
-    };
+    inherit janePackages janePackage_0_14 janePackage_0_12 janePackage_0_11
+      janeStreet_0_14 janeStreet_0_12;
 
     janeStreet_0_9_0 = import ../development/ocaml-modules/janestreet/old.nix {
       self = self.janeStreet_0_9_0;
@@ -1523,7 +1532,7 @@ let
 
     hol_light = callPackage ../applications/science/logic/hol_light { };
 
-  })).overrideScope' liftJaneStreet;
+  }));
 
 in let inherit (pkgs) callPackage; in rec
 {
