From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/33] lib/systems: factor tripleFromSkeleton out of tripleFromSystem
Date: Wed, 31 May 2023 16:53:50 +0000
Message-ID: <235230.patch.9a2c5b16da6e@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/9a2c5b16da6e7cae830cf4eecb9fdaabcc6eba37
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tripleFromSkeleton contains the same logic found in
tripleFromSystem, but is capable of operating on unvalidated
attrsets-of-strings.
---
 lib/systems/parse.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index f43b9065b7eb..6fd72885ab97 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -506,16 +506,29 @@ rec {
       lib.optionalString (kernel.name == "netbsd" &&
                           gnuNetBSDDefaultExecFormat cpu != kernel.execFormat)
         kernel.execFormat.name;
-    optAbi = lib.optionalString (abi != abis.unknown) "-${abi.name}";
+    in
+      tripleFromSkeleton {
+        cpu = cpu.name;
+        vendor = vendor.name;
+        kernel = kernelName kernel;
+        inherit optExecFormat;
+        abi = abi.name;
+      };
+
+  tripleFromSkeleton = { cpu, vendor, kernel, optExecFormat?"", abi }: let
+    optAbi = lib.optionalString (abi != "unknown") "-${abi}";
+
+    # this allows to print a "vendorless" skeleton
+    optVendor = lib.optionalString (vendor != null) "-${vendor}";
   in
     # gnu-config considers "mingw32" and "cygwin" to be kernels.
     # This is obviously bogus, which is why nixpkgs has historically
     # parsed them differently.  However for regression testing
     # reasons (see lib/tests/triples.nix) we need to replicate this
     # quirk when unparsing in order to round-trip correctly.
-    if      abi == abis.cygnus        then "${cpu.name}-${vendor.name}-cygwin"
-    else if kernel == kernels.windows then "${cpu.name}-${vendor.name}-mingw32"
-    else "${cpu.name}-${vendor.name}-${kernelName kernel}${optExecFormat}${optAbi}";
+    if      abi == "cygnus"     then "${cpu}${optVendor}-cygwin"
+    else if kernel == "windows" then "${cpu}${optVendor}-mingw32"
+    else "${cpu}${optVendor}-${kernel}${optExecFormat}${optAbi}";
 
   ################################################################################
 
