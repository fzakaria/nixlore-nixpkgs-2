From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of pdp11 cross-compile
Date: Sun, 01 Aug 2021 18:42:50 +0000
Message-ID: <131332.c890567629@nixpkgs.nixlore.dev>
In-Reply-To: <131332@nixpkgs.nixlore.dev>
References: <131332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131332#issuecomment-890567629
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The canonical GNU triple is `pdp11-dec-aout`, as reported by `config.sub pdp11-aout`.

From my reading of the Nix source code (https://github.com/NixOS/nix/blob/master/configure.ac#L12), the Nix double for this would then be `pdp11-aout`.

Based on that, I suggest the following changes:

```diff
diff --git i/lib/systems/doubles.nix w/lib/systems/doubles.nix
index 47b9d8b8584..7998ceeb78b 100644
--- i/lib/systems/doubles.nix
+++ w/lib/systems/doubles.nix
@@ -6,6 +6,9 @@ let
   inherit (lib.attrsets) matchAttrs;
 
   all = [
+    # a.out
+    "pdp11-aout"
+
     # Cygwin
     "i686-cygwin" "x86_64-cygwin"
 
@@ -39,8 +42,8 @@ let
 
     # none
     "aarch64-none" "arm-none" "armv6l-none" "avr-none" "i686-none" "msp430-none"
-    "or1k-none" "powerpc-none" "riscv32-none" "riscv64-none" "vc4-none" "pdp11-none"
-    "x86_64-none" "pdp11-none"
+    "or1k-none" "powerpc-none" "riscv32-none" "riscv64-none" "vc4-none"
+    "x86_64-none"
 
     # OpenBSD
     "i686-openbsd" "x86_64-openbsd"
diff --git i/lib/systems/parse.nix w/lib/systems/parse.nix
index cac79810fe1..c86b7c9eac0 100644
--- i/lib/systems/parse.nix
+++ w/lib/systems/parse.nix
@@ -228,6 +228,7 @@ rec {
 
   vendors = setTypes types.openVendor {
     apple = {};
+    dec = {};
     pc = {};
     # Actually matters, unlocking some MinGW-w64-specific options in GCC. See
     # bottom of https://sourceforge.net/p/mingw-w64/wiki2/Unicode%20apps/
@@ -301,7 +302,7 @@ rec {
     ghcjs    = { execFormat = unknown; families = { }; };
     genode   = { execFormat = elf;     families = { }; };
     mmixware = { execFormat = unknown; families = { }; };
-    # aout     = { execFormat = aout; families = { }; };
+    aout     = { execFormat = aout;    families = { }; }
   } // { # aliases
     # 'darwin' is the kernel for all of them. We choose macOS by default.
     darwin = kernels.macos;
@@ -391,8 +392,6 @@ rec {
   mkSkeletonFromList = l: {
     "1" = if elemAt l 0 == "avr"
         then { cpu = elemAt l 0; kernel = "none"; abi = "unknown"; }
-      else if elemAt l 0 == "pdp11"
-        then { cpu = elemAt l 0; kernel = "none"; abi = "aout"; }
       else throw "Target specification with 1 components is ambiguous";
     "2" = # We only do 2-part hacks for things Nix already supports
       if elemAt l 1 == "cygwin"
@@ -453,6 +452,7 @@ rec {
       vendor =
         /**/ if args ? vendor    then getVendor args.vendor
         else if isDarwin  parsed then vendors.apple
+        else if isPdp11   parsed then vendors.dec
         else if isWindows parsed then vendors.pc
         else                     vendors.unknown;
       kernel = if hasPrefix "darwin" args.kernel      then getKernel "darwin"
@@ -476,7 +476,6 @@ rec {
   doubleFromSystem = { cpu, kernel, abi, ... }:
     /**/ if abi == abis.cygnus       then "${cpu.name}-cygwin"
     else if kernel.families ? darwin then "${cpu.name}-darwin"
-    else if cpu.name == "pdp11" then "pdp11-aout"
     else "${cpu.name}-${kernel.name}";
 
   tripleFromSystem = { cpu, vendor, kernel, abi, ... } @ sys: assert isSystem sys; let
```

This fixes the vendor, and removes all the hacks that were previously trying to turn `none` into `aout`.
