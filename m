From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] lib.systems.parse: rename abis.unknown to abis.""
Date: Sat, 19 Aug 2023 01:19:27 +0000
Message-ID: <250073.patch.7ae1a58db7c2@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/7ae1a58db7c28c73e9490fd6b87821d31a905c33
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix                         | 20 ++++++---
 lib/tests/triples.nix                         |  2 +-
 pkgs/build-support/rust/lib/default.nix       |  2 +-
 .../gnu-config/javascript-unknown-ghcjs.patch | 43 +++++++++++++++++++
 pkgs/servers/ldap/lldap/default.nix           |  2 +-
 5 files changed, 59 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/libraries/gnu-config/javascript-unknown-ghcjs.patch

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 65fd38a10989..578652ff6af5 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -325,7 +325,7 @@ rec {
     merge = mergeOneOption;
   };
 
-  types.abi = enum (attrValues abis);
+  types.abi = enum (attrValues (builtins.removeAttrs abis ["unknown"]));
 
   abis = setTypes types.openAbi rec {
     cygnus       = { kernels = [ "windows" ]; };
@@ -387,8 +387,14 @@ rec {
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
@@ -431,7 +437,7 @@ rec {
       !(isJavaScript components ->
         (vendor.name == "unknown" || vendor.name == "") &&
         kernel == kernels.ghcjs &&
-        abi == abis.unknown)
+        abi == abis."")
       -> throw ''
       The special "javascript" cpu may be used only in the nonstandard triple
       "javascript-unknown-ghcjs".  You tried to create
@@ -446,7 +452,7 @@ rec {
 
   mkSkeletonFromList = l: {
     "1" = if elemAt l 0 == "avr"
-      then { cpu = elemAt l 0; kernel = "none"; abi = "unknown"; }
+      then { cpu = elemAt l 0; kernel = "none"; abi = ""; }
       else throw "Target specification with 1 components is ambiguous";
     "2" = # We only do 2-part hacks for things Nix already supports
       if elemAt l 1 == "cygwin"
@@ -532,7 +538,7 @@ rec {
           else if (isx86_64 parsed || isAarch64 parsed) &&
                   isLittleEndian parsed &&
                   parsed.kernel == kernels.darwin &&
-                  parsed.abi == abis.unknown then
+                  parsed.abi == abis."" then
                     vendors.apple    # nixpkgs-specific behavior
           else if isx86 parsed && isLinux parsed then vendors.pc
           else if ((abi=="eabi" || abi=="eabihf")) && !(isLinux parsed || isNetBSD parsed) then vendor_
@@ -553,7 +559,7 @@ rec {
             then abis.gnueabihf
             else abis.gnueabi
           else abis.gnu
-        else                     abis.unknown;
+        else                     abis."";
     };
 
   in mkSystem parsed;
@@ -594,7 +600,7 @@ rec {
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
index eb80aa9950ae..80f1afdf37e1 100644
--- a/pkgs/build-support/rust/lib/default.nix
+++ b/pkgs/build-support/rust/lib/default.nix
@@ -52,7 +52,7 @@ rec {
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
diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
index 44678a71db1e..cb5eba24e95d 100644
--- a/pkgs/servers/ldap/lldap/default.nix
+++ b/pkgs/servers/ldap/lldap/default.nix
@@ -24,7 +24,7 @@ let
           cpu.name = "wasm32";
           vendor.name = "unknown";
           kernel.name = "unknown";
-          abi.name = "unknown";
+          abi.name = "";
         };
       };
     };
