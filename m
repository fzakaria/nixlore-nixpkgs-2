From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/33] lib.systems.parse: rename abis.unknown to abis.""
Date: Wed, 31 May 2023 16:54:09 +0000
Message-ID: <235230.patch.85835813172f@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/85835813172f978184ac1a926473d367f7572845
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix                         | 20 ++++++---
 lib/tests/triples.nix                         |  2 +-
 pkgs/build-support/rust/lib/default.nix       |  2 +-
 .../gnu-config/javascript-unknown-ghcjs.patch | 43 +++++++++++++++++++
 4 files changed, 58 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/libraries/gnu-config/javascript-unknown-ghcjs.patch

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index c9764293b96b..e9b4d139b481 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -334,7 +334,7 @@ rec {
     merge = mergeOneOption;
   };
 
-  types.abi = enum (attrValues abis);
+  types.abi = enum (attrValues (builtins.removeAttrs abis ["unknown"]));
 
   abis = setTypes types.openAbi rec {
     cygnus       = { kernels = [ "windows" ]; };
@@ -396,8 +396,14 @@ rec {
     uclibceabihf = { float = "hard"; inherit (uclibc) kernels; };
     uclibc       = { kernels = [ "linux" ]; };
 
+    "" = { kernels = [ "darwin" "freebsd12" "freebsd13" "freebsd" "genode" "solaris2" "solaris" "ghcjs" "mmixware" "netbsd" "none" "" "openbsd" "redox" "wasi" ]; };
+
     # in gnu-config triples, this abi is actually the empty string "" rather than "-unknown"
-    unknown = { kernels = [ "darwin" "freebsd12" "freebsd13" "freebsd" "genode" "solaris2" "solaris" "ghcjs" "mmixware" "netbsd" "none" "" "openbsd" "redox" "wasi" ]; };
+    unknown =
+      # Added 2023-08-18.  When removing, please also remove the
+      # `removeAttrs ["unknown"]` in lib.tests.triples and
+      # lib.systems.types.abi
+      abis."" // { assertions = lib.warn "please use abis.\"\" instead; \"unknown\" is not a valid ABI." [ ]; };
   };
 
   ################################################################################
@@ -440,7 +446,7 @@ rec {
       !(isJavaScript components ->
         (vendor.name == "unknown" || vendor.name == "") &&
         kernel == kernels.ghcjs &&
-        abi == abis.unknown)
+        abi == abis."")
       -> throw ''
       The special "javascript" cpu may be used only in the nonstandard triple
       "javascript-unknown-ghcjs".  You tried to create
@@ -455,7 +461,7 @@ rec {
 
   mkSkeletonFromList = l: {
     "1" = if elemAt l 0 == "avr"
-      then { cpu = elemAt l 0; kernel = "none"; abi = "unknown"; }
+      then { cpu = elemAt l 0; kernel = "none"; abi = ""; }
       else throw "Target specification with 1 components is ambiguous";
     "2" = # We only do 2-part hacks for things Nix already supports
       if elemAt l 1 == "cygwin"
@@ -541,7 +547,7 @@ rec {
           else if (isx86_64 parsed || isAarch64 parsed) &&
                   isLittleEndian parsed &&
                   parsed.kernel == kernels.darwin &&
-                  parsed.abi == abis.unknown then
+                  parsed.abi == abis."" then
                     vendors.apple    # nixpkgs-specific behavior
           else if isx86 parsed && isLinux parsed then vendors.pc
           else if ((abi=="eabi" || abi=="eabihf")) && !(isLinux parsed || isNetBSD parsed) then vendor_
@@ -562,7 +568,7 @@ rec {
             then abis.gnueabihf
             else abis.gnueabi
           else abis.gnu
-        else                     abis.unknown;
+        else                     abis."";
     };
 
   in mkSystem parsed;
@@ -603,7 +609,7 @@ rec {
     });
 
   tripleFromSkeleton = { cpu, vendor, kernel, optExecFormat?"", abi }: let
-    optAbi = lib.optionalString (abi != "unknown") "-${abi}";
+    optAbi = lib.optionalString (abi != "") "-${abi}";
     optVendor = lib.optionalString (vendor != "") "-${vendor}";
     optKernel = lib.optionalString (kernel != "") "-${kernel}";
   in
diff --git a/lib/tests/triples.nix b/lib/tests/triples.nix
index 83fa5cfe5241..31930f4e749d 100644
--- a/lib/tests/triples.nix
+++ b/lib/tests/triples.nix
@@ -40,7 +40,7 @@ let
       cpu    = cpuTypes;
       vendor = vendors;
       kernel = kernels;
-      abi    = abis;
+      abi    = builtins.removeAttrs abis [ "unknown" ];   # abis.unknown is a deprecation warning
     })
 
     # drop the structure; keep only the `name` attribute for each possibility
diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
index 48e218b31365..2c0458cffed4 100644
--- a/pkgs/build-support/rust/lib/default.nix
+++ b/pkgs/build-support/rust/lib/default.nix
@@ -56,7 +56,7 @@ rec {
     }.${cpu.name} or cpu.name;
     vendor_ = toTargetVendor platform;
   in platform.rustc.config
-    or "${cpu_}-${vendor_}-${kernel.name}${lib.optionalString (abi.name != "unknown") "-${abi.name}"}";
+    or "${cpu_}-${vendor_}-${kernel.name}${lib.optionalString (abi.name != "") "-${abi.name}"}";
 
   # Returns the name of the rust target if it is standard, or the json file
   # containing the custom target spec.
diff --git a/pkgs/development/libraries/gnu-config/javascript-unknown-ghcjs.patch b/pkgs/development/libraries/gnu-config/javascript-unknown-ghcjs.patch
new file mode 100644
index 000000000000..4a4318052077
--- /dev/null
+++ b/pkgs/development/libraries/gnu-config/javascript-unknown-ghcjs.patch
@@ -0,0 +1,43 @@
+diff --git a/config.sub b/config.sub
+index 6ae2502..c2c9200 100755
+--- a/config.sub
++++ b/config.sub
+@@ -1200,6 +1200,7 @@ case $cpu-$vendor in
+ 			| d10v | d30v | dlx | dsp16xx \
+ 			| e2k | elxsi | epiphany \
+ 			| f30[01] | f700 | fido | fr30 | frv | ft32 | fx80 \
++			| javascript \
+ 			| h8300 | h8500 \
+ 			| hppa | hppa1.[01] | hppa2.0 | hppa2.0[nw] | hppa64 \
+ 			| hexagon \
+@@ -1702,6 +1703,11 @@ case $os in
+ 	# VxWorks passes extra cpu info in the 4th filed.
+ 	simlinux | simwindows | spe)
+ 		;;
++	# The "javascript-unknown-ghcjs" triple is used by GHC; we
++	# accept it here in order to tolerate that, but reject any
++	# variations.
++	ghcjs)
++		;;
+ 	# Now accept the basic system types.
+ 	# The portable systems comes first.
+ 	# Each alternative MUST end in a * to match a version number.
+@@ -1884,6 +1890,18 @@ case $vendor in
+ 		;;
+ esac
+ 
++# Here we handle the constraint that a (synthetic) cpu and os are
++# valid only in combination with each other and nowhere else.
++case $cpu-$os in
++	javascript-ghcjs)
++		;;
++	javascript-* | *-ghcjs)
++		echo "Invalid configuration '$1': cpu '$cpu' is not valid with os '$os'" 1>&2
++		exit 1
++		;;
++esac
++
++
+ echo "$cpu-$vendor-${kernel:+$kernel-}$os"
+ exit
+ 
