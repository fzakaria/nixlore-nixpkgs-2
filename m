From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/35] minimal-bootstrap: dont use top-level newScope to prevent accidentally using top-level attrs
Date: Mon, 24 Apr 2023 05:08:27 +0000
Message-ID: <227914.patch.06e21ebba590@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914/commits/06e21ebba59065969c57876764829d72eeca3534
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Emily Trau <me@angus.ws>
---
 .../linux/minimal-bootstrap/default.nix       | 32 +++++++++++--------
 .../minimal-bootstrap/stage0-posix/utils.nix  |  9 ++----
 pkgs/top-level/all-packages.nix               |  5 ++-
 3 files changed, 26 insertions(+), 20 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index fd1693e761b6..d0e1d553d15d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -1,20 +1,26 @@
 { lib
-, newScope
-, stdenv
+, config
+, buildPlatform
+, hostPlatform
 }:
 
-lib.makeScope newScope (self: with self; {
-  fetchurl = import ../../../build-support/fetchurl/boot.nix {
-    inherit (stdenv.buildPlatform) system;
-  };
+lib.makeScope
+  # Prevent using top-level attrs to protect against introducing dependency on
+  # non-bootstrap packages by mistake. Any top-level inputs must be explicitly
+  # declared here.
+  (extra: lib.callPackageWith ({ inherit lib config buildPlatform hostPlatform; } // extra))
+  (self: with self; {
+    fetchurl = import ../../../build-support/fetchurl/boot.nix {
+      inherit (buildPlatform) system;
+    };
 
-  inherit (callPackage ./stage0-posix { }) kaem m2libc mescc-tools mescc-tools-extra writeTextFile writeText runCommand;
+    inherit (callPackage ./stage0-posix { }) kaem m2libc mescc-tools mescc-tools-extra writeTextFile writeText runCommand;
 
-  mes = callPackage ./mes { };
-  inherit (mes) mes-libc;
+    mes = callPackage ./mes { };
+    inherit (mes) mes-libc;
 
-  ln-boot = callPackage ./ln-boot { };
+    ln-boot = callPackage ./ln-boot { };
 
-  tinycc-bootstrappable = callPackage ./tinycc/bootstrappable.nix { };
-  tinycc-mes = callPackage ./tinycc/mes.nix { };
-})
+    tinycc-bootstrappable = callPackage ./tinycc/bootstrappable.nix { };
+    tinycc-mes = callPackage ./tinycc/mes.nix { };
+  })
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
index 239d17e4fbc8..4d44b7447fb9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
@@ -1,7 +1,6 @@
 { lib
-, stdenv
+, buildPlatform
 , callPackage
-, fetchurl
 , kaem
 , kaem-unwrapped
 , mescc-tools
@@ -9,9 +8,7 @@
 }:
 
 let
-  checkMeta = callPackage ../../../../stdenv/generic/check-meta.nix {
-    inherit (stdenv) hostPlatform;
-  };
+  checkMeta = callPackage ../../../../stdenv/generic/check-meta.nix { };
 in
 rec {
   derivationWithMeta = attrs:
@@ -24,7 +21,7 @@ rec {
       validity.handled
       ({ inherit meta passthru; } // passthru)
       (derivation ({
-        inherit (stdenv.buildPlatform) system;
+        inherit (buildPlatform) system;
         inherit (meta) name;
       } // (builtins.removeAttrs attrs [ "meta" "passthru" ])));
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfdc90afaa85..1e8b1b9c6577 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26943,7 +26943,10 @@ with pkgs;
 
   metastore = callPackage ../os-specific/linux/metastore { };
 
-  minimal-bootstrap = recurseIntoAttrs (callPackage ../os-specific/linux/minimal-bootstrap { });
+  minimal-bootstrap = recurseIntoAttrs (import ../os-specific/linux/minimal-bootstrap {
+    inherit (stdenv) buildPlatform hostPlatform;
+    inherit lib config;
+  });
 
   mingetty = callPackage ../os-specific/linux/mingetty { };
 
