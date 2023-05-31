From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/33] lib/systems: add kernels."", distinct from kernels.none
Date: Wed, 31 May 2023 16:54:05 +0000
Message-ID: <235230.patch.b414cc9947e6@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/b414cc9947e642593cbfdbb83c3652494b0a5035
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds support for triples with a missing kernel, rather
than kernel="none".  It also adds a parser case for triples which
have a vendor and abi, but no kernel.

This allows to parse "*-unknown-elf" triples.

Closes #230160.
---
 lib/systems/inspect.nix |  2 +-
 lib/systems/parse.nix   | 23 +++++++++++++++++------
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 8aba8f891371..fc98bcfd051a 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -84,7 +84,7 @@ rec {
     isRedox        = { kernel = kernels.redox; };
     isGhcjs        = { kernel = kernels.ghcjs; };
     isGenode       = { kernel = kernels.genode; };
-    isNone         = { kernel = kernels.none; };
+    isNone         = [ { kernel = kernels.none; } { kernel = kernels.""; } ];
 
     isAndroid      = [ { abi = abis.android; } { abi = abis.androideabi; } ];
     isGnu          = with abis; map (a: { abi = a; }) [ gnuabi64 gnuabin32 gnu gnueabi gnueabihf gnuabielfv1 gnuabielfv2 ];
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index c727763ef1f3..6556eef9897c 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -309,6 +309,7 @@ rec {
     linux    = { execFormat = elf;     families = { }; };
     netbsd   = { execFormat = elf;     families = { inherit bsd; }; };
     none     = { execFormat = unknown; families = { }; };
+    ""       = { execFormat = unknown; families = { }; };
     openbsd  = { execFormat = elf;     families = { inherit bsd; }; };
     solaris2 = { execFormat = elf;     families = { }; name = "solaris"; version = 2; };
     wasi     = { execFormat = wasm;    families = { }; };
@@ -346,7 +347,7 @@ rec {
     eabihf       = { float = "hard"; kernels = builtins.attrNames kernels; };
 
     # Other architectures should use ELF in embedded situations.
-    elf          = { kernels = [ ]; };
+    elf          = { kernels = [ "" ]; };
 
     androideabi  = { inherit (android) kernels; };
     android      = { kernels = [ "linux" ];
@@ -396,7 +397,7 @@ rec {
     uclibc       = { kernels = [ "linux" ]; };
 
     # in gnu-config triples, this abi is actually the empty string "" rather than "-unknown"
-    unknown = { kernels = [ "darwin" "freebsd12" "freebsd13" "freebsd" "genode" "solaris2" "solaris" "ghcjs" "mmixware" "netbsd" "none" "openbsd" "redox" "wasi" ]; };
+    unknown = { kernels = [ "darwin" "freebsd12" "freebsd13" "freebsd" "genode" "solaris2" "solaris" "ghcjs" "mmixware" "netbsd" "none" "" "openbsd" "redox" "wasi" ]; };
   };
 
   ################################################################################
@@ -441,12 +442,21 @@ rec {
       else if elemAt l 1 == "windows"
         then { cpu = elemAt l 0;                      kernel = "windows";  abi = "msvc";     }
       else if (elemAt l 1) == "elf"
-        then { cpu = elemAt l 0;                      kernel = "none";     abi = elemAt l 1; }
+        then { cpu = elemAt l 0;                      kernel = "";         abi = elemAt l 1; }
       else   { cpu = elemAt l 0;                      kernel = elemAt l 1;                   };
     "3" =
+      # cpu-vendor-""-abi
+      if elemAt l 1 == "unknown" && elemAt l 2 == "elf"
+      then {
+        cpu    = elemAt l 0;
+        vendor = elemAt l 1;
+        kernel = "";
+        abi    = elemAt l 2;
+      }
       # cpu-kernel-environment
-      if elemAt l 1 == "linux" ||
-         elem (elemAt l 2) ["eabi" "eabihf" "elf" "gnu"]
+      else if elemAt l 1 == "linux" ||
+              elemAt l 1 == "none" ||
+              elem (elemAt l 2) ["eabi" "eabihf" "elf" "gnu"]
       then {
         cpu    = elemAt l 0;
         kernel = elemAt l 1;
@@ -569,6 +579,7 @@ rec {
   tripleFromSkeleton = { cpu, vendor, kernel, optExecFormat?"", abi }: let
     optAbi = lib.optionalString (abi != "unknown") "-${abi}";
     optVendor = lib.optionalString (vendor != "") "-${vendor}";
+    optKernel = lib.optionalString (kernel != "") "-${kernel}";
   in
     # gnu-config considers "mingw32" and "cygwin" to be kernels.
     # This is obviously bogus, which is why nixpkgs has historically
@@ -577,7 +588,7 @@ rec {
     # quirk when unparsing in order to round-trip correctly.
     if      abi == "cygnus"     then "${cpu}${optVendor}-cygwin"
     else if kernel == "windows" then "${cpu}${optVendor}-mingw32"
-    else "${cpu}${optVendor}-${kernel}${optExecFormat}${optAbi}";
+    else "${cpu}${optVendor}${optKernel}${optExecFormat}${optAbi}";
 
   # To "canonicalize" a triple is to parse it and then unparse (turn
   # back into a string) it.
