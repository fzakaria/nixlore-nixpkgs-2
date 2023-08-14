From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] lib/systems: fix vendor fallback logic
Date: Mon, 14 Aug 2023 10:14:46 +0000
Message-ID: <249090.patch.af449404551f@nixpkgs.nixlore.dev>
In-Reply-To: <249090@nixpkgs.nixlore.dev>
References: <249090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249090/commits/af449404551f5965eed3b6faac7516462a9dc553
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes the logic for handling missing/unknown vendor
fields in triples, and extends it to handle mmix and microblaze
CPU-types.
---
 lib/systems/parse.nix | 35 ++++++++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 6f476e30823e..da0c4b12c610 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -462,9 +462,7 @@ rec {
 
   # This should revert the job done by config.guess from the gcc compiler.
   mkSystemFromSkeleton = { cpu
-                         , # Optional, but fallback too complex for here.
-                           # Inferred below instead.
-                           vendor ? assert false; null
+                         , vendor ? ""
                          , kernel
                          , # Also inferred below
                            abi    ? assert false; null
@@ -474,13 +472,36 @@ rec {
     getKernel = name:  kernels.${name} or (throw "Unknown kernel: ${name}");
     getAbi    = name:     abis.${name} or (throw "Unknown ABI: ${name}");
 
+    vendor_ = getVendor vendor;
+
+    # These the three CPUs for which gnu-config will sometimes
+    # clobber an explicitly-specified `-unknown` vendor with
+    # something else.
+    clobberedVendor =
+      if      isS390 parsed        then vendors.ibm
+      else if isMicroBlaze parsed  then vendors.xilinx
+      else if isMmix parsed        then vendors.knuth
+      else if isVc4 parsed         then vendors.""     # hack for nonstandard triple
+      else vendors.unknown;
+
     parsed = {
       cpu = getCpu args.cpu;
       vendor =
-        /**/ if args ? vendor    then getVendor args.vendor
-        else if isDarwin  parsed then vendors.apple
-        else if isWindows parsed then vendors.pc
-        else                     vendors.unknown;
+          if vendor_ == vendors.unknown then clobberedVendor
+          else if vendor_ != vendors."" then vendor_
+          else if (isx86_64 parsed || isi686 parsed) &&
+                  parsed.abi == abis.gnu then
+                    vendors.unknown  # nixpkgs-specific behavior
+          else if (isx86_64 parsed || isAarch64 parsed) &&
+                  isLittleEndian parsed &&
+                  parsed.kernel == kernels.darwin &&
+                  parsed.abi == abis.unknown then
+                    vendors.apple    # nixpkgs-specific behavior
+          else if isx86 parsed && isLinux parsed then vendors.pc
+          else if (args?abi && (args.abi=="eabi" || args.abi=="eabihf")) && !(isLinux parsed || isNetBSD parsed) then vendor_
+          else if isx86 parsed then vendors.pc
+          else clobberedVendor;
+
       kernel = if hasPrefix "darwin" args.kernel      then getKernel "darwin"
                else if hasPrefix "netbsd" args.kernel then getKernel "netbsd"
                else                                   getKernel args.kernel;
