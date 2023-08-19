From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/27] lib/systems: rename vendors.none -> vendors.""
Date: Sat, 19 Aug 2023 01:19:09 +0000
Message-ID: <250073.patch.7771d9a15954@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/7771d9a15954c03c67066f67ec60a0f5f76c0094
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnu-config does not recognize `none` as a vendor -- that string
describes a *kernel*
---
 lib/systems/parse.nix                   | 12 ++++++------
 pkgs/build-support/rust/lib/default.nix |  6 ++++--
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 6c95a206fb5b..2eeb80c6d91b 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -227,7 +227,10 @@ rec {
     # bottom of https://sourceforge.net/p/mingw-w64/wiki2/Unicode%20apps/
     w64 = {};
 
-    none = {};
+    # gnu-config distinguishes between `foo-bar-baz` and
+    # `foo-unknown-bar-baz`; we use `""` to represent the
+    # former case.
+    "" = { name = ""; };
     unknown = {};
   };
 
@@ -413,7 +416,7 @@ rec {
       else if elemAt l 1 == "windows"
         then { cpu = elemAt l 0;                      kernel = "windows";  abi = "msvc";     }
       else if (elemAt l 1) == "elf"
-        then { cpu = elemAt l 0; vendor = "unknown";  kernel = "none";     abi = elemAt l 1; }
+        then { cpu = elemAt l 0;                      kernel = "none";     abi = elemAt l 1; }
       else   { cpu = elemAt l 0;                      kernel = elemAt l 1;                   };
     "3" =
       # cpu-kernel-environment
@@ -423,7 +426,6 @@ rec {
         cpu    = elemAt l 0;
         kernel = elemAt l 1;
         abi    = elemAt l 2;
-        vendor = "unknown";
       }
       # cpu-vendor-os
       else if elemAt l 1 == "apple" ||
@@ -508,9 +510,7 @@ rec {
 
   tripleFromSkeleton = { cpu, vendor, kernel, optExecFormat?"", abi }: let
     optAbi = lib.optionalString (abi != "unknown") "-${abi}";
-
-    # this allows to print a "vendorless" skeleton
-    optVendor = lib.optionalString (vendor != null) "-${vendor}";
+    optVendor = lib.optionalString (vendor != "") "-${vendor}";
   in
     # gnu-config considers "mingw32" and "cygwin" to be kernels.
     # This is obviously bogus, which is why nixpkgs has historically
diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
index aa5ba14c1397..eb80aa9950ae 100644
--- a/pkgs/build-support/rust/lib/default.nix
+++ b/pkgs/build-support/rust/lib/default.nix
@@ -31,10 +31,12 @@ rec {
       ++ lib.optional platform.isWindows "windows";
 
   # https://doc.rust-lang.org/reference/conditional-compilation.html#target_vendor
-  toTargetVendor = platform: let
+  toTargetVendor = platform: if platform.isDarwin then "apple" else let
     inherit (platform.parsed) vendor;
-  in platform.rustc.platform.vendor or {
+  in
+    platform.rustc.platform.vendor or {
     "w64" = "pc";
+    "" = "unknown";
   }.${vendor.name} or vendor.name;
 
   # Returns the name of the rust target, even if it is custom. Adjustments are
