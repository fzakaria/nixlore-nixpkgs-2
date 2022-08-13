From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] lib: add serenity doubles
Date: Sat, 13 Aug 2022 19:36:42 +0000
Message-ID: <186484.patch.31a15e441273@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484/commits/31a15e4412734a9e26eee7230071fbd241acffb9
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix  |  2 ++
 lib/systems/doubles.nix  |  4 ++++
 lib/systems/examples.nix |  7 +++++++
 lib/systems/inspect.nix  |  3 ++-
 lib/systems/parse.nix    | 11 ++++++-----
 lib/tests/systems.nix    |  7 ++++---
 6 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 78ccd50ba79a..d9862db6e8e7 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -69,6 +69,7 @@ rec {
         else if final.isNetBSD              then "nblibc"
         else if final.isAvr                 then "avrlibc"
         else if final.isGhcjs               then null
+        else if final.isSerenity            then "serenity"
         else if final.isNone                then "newlib"
         # TODO(@Ericson2314) think more about other operating systems
         else                                     "native/impure";
@@ -117,6 +118,7 @@ rec {
           wasi = "Wasi";
           redox = "Redox";
           genode = "Genode";
+          serenity = "SerenityOS";
         }.${final.parsed.kernel.name} or null;
 
          # uname -m
diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 66bf3d872bee..0f49f7e732aa 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -51,6 +51,9 @@ let
     # Redox
     "x86_64-redox"
 
+    # Serenity
+    "x86_64-serenity"
+
     # WASI
     "wasm64-wasi" "wasm32-wasi"
 
@@ -110,6 +113,7 @@ in {
   unix          = filterDoubles predicates.isUnix;
   wasi          = filterDoubles predicates.isWasi;
   redox         = filterDoubles predicates.isRedox;
+  serenity      = filterDoubles predicates.isSerenity;
   windows       = filterDoubles predicates.isWindows;
   genode        = filterDoubles predicates.isGenode;
 
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 45b95c150fce..c14008eb8a7d 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -325,6 +325,13 @@ rec {
     useLLVM = true;
   };
 
+  #
+  # Serenity
+  #
+  x86_64-serenity = {
+    config = "x86_64-pc-serenity";
+  };
+
   # Ghcjs
   ghcjs = {
     # This triple is special to GHC/Cabal/GHCJS and not recognized by autotools
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 89e9f4231d97..cae5293d0070 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -68,7 +68,7 @@ rec {
 
     isBSD          = { kernel = { families = { inherit (kernelFamilies) bsd; }; }; };
     isDarwin       = { kernel = { families = { inherit (kernelFamilies) darwin; }; }; };
-    isUnix         = [ isBSD isDarwin isLinux isSunOS isCygwin isRedox ];
+    isUnix         = [ isBSD isDarwin isLinux isSunOS isCygwin isRedox isSerenity ];
 
     isMacOS        = { kernel = kernels.macos; };
     isiOS          = { kernel = kernels.ios; };
@@ -84,6 +84,7 @@ rec {
     isRedox        = { kernel = kernels.redox; };
     isGhcjs        = { kernel = kernels.ghcjs; };
     isGenode       = { kernel = kernels.genode; };
+    isSerenity     = { kernel = kernels.serenity; };
     isNone         = { kernel = kernels.none; };
 
     isAndroid      = [ { abi = abis.android; } { abi = abis.androideabi; } ];
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 6eb4f27cc519..430ae0c7feaa 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -297,6 +297,7 @@ rec {
     ghcjs    = { execFormat = unknown; families = { }; };
     genode   = { execFormat = elf;     families = { }; };
     mmixware = { execFormat = unknown; families = { }; };
+    serenity = { execFormat = elf;     families = { }; };
   } // { # aliases
     # 'darwin' is the kernel for all of them. We choose macOS by default.
     darwin = kernels.macos;
@@ -425,7 +426,7 @@ rec {
       }
       # cpu-vendor-os
       else if elemAt l 1 == "apple" ||
-              elem (elemAt l 2) [ "wasi" "redox" "mmixware" "ghcjs" "mingw32" ] ||
+              elem (elemAt l 2) [ "wasi" "redox" "mmixware" "ghcjs" "mingw32" "serenity" ] ||
               hasPrefix "freebsd" (elemAt l 2) ||
               hasPrefix "netbsd" (elemAt l 2) ||
               hasPrefix "genode" (elemAt l 2)
@@ -458,10 +459,10 @@ rec {
     parsed = {
       cpu = getCpu args.cpu;
       vendor =
-        /**/ if args ? vendor    then getVendor args.vendor
-        else if isDarwin  parsed then vendors.apple
-        else if isWindows parsed then vendors.pc
-        else                     vendors.unknown;
+        /**/ if args ? vendor                         then getVendor args.vendor
+        else if isDarwin  parsed                      then vendors.apple
+        else if isWindows parsed || isSerenity parsed then vendors.pc
+        else                                          vendors.unknown;
       kernel = if hasPrefix "darwin" args.kernel      then getKernel "darwin"
                else if hasPrefix "netbsd" args.kernel then getKernel "netbsd"
                else                                   getKernel args.kernel;
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index fe4657c9dee6..8c703b4298eb 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -36,7 +36,7 @@ lib.runTests (
 # sanity check before committing :).
 
 (with lib.systems.doubles; {
-  testall = mseteq all (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ wasi ++ windows ++ embedded ++ mmix ++ js ++ genode ++ redox);
+  testall = mseteq all (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ wasi ++ windows ++ embedded ++ mmix ++ js ++ genode ++ redox ++ serenity);
 
   testarm = mseteq arm [ "armv5tel-linux" "armv6l-linux" "armv6l-netbsd" "armv6l-none" "armv7a-linux" "armv7a-netbsd" "armv7l-linux" "armv7l-netbsd" "arm-none" "armv7a-darwin" ];
   testarmv7 = mseteq armv7 [ "armv7a-darwin" "armv7a-linux" "armv7l-linux" "armv7a-netbsd" "armv7l-netbsd" ];
@@ -48,7 +48,7 @@ lib.runTests (
   testriscv32 = mseteq riscv32 [ "riscv32-linux" "riscv32-netbsd" "riscv32-none" ];
   testriscv64 = mseteq riscv64 [ "riscv64-linux" "riscv64-netbsd" "riscv64-none" ];
   tests390x = mseteq s390x [ "s390x-linux" "s390x-none" ];
-  testx86_64 = mseteq x86_64 [ "x86_64-linux" "x86_64-darwin" "x86_64-freebsd13" "x86_64-genode" "x86_64-redox" "x86_64-openbsd" "x86_64-netbsd" "x86_64-cygwin" "x86_64-solaris" "x86_64-windows" "x86_64-none" ];
+  testx86_64 = mseteq x86_64 [ "x86_64-linux" "x86_64-darwin" "x86_64-freebsd13" "x86_64-genode" "x86_64-redox" "x86_64-openbsd" "x86_64-netbsd" "x86_64-cygwin" "x86_64-solaris" "x86_64-windows" "x86_64-serenity" "x86_64-none" ];
 
   testcygwin = mseteq cygwin [ "i686-cygwin" "x86_64-cygwin" ];
   testdarwin = mseteq darwin [ "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ];
@@ -61,7 +61,8 @@ lib.runTests (
   testnetbsd = mseteq netbsd [ "aarch64-netbsd" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "i686-netbsd" "m68k-netbsd" "mipsel-netbsd" "powerpc-netbsd" "riscv32-netbsd" "riscv64-netbsd" "x86_64-netbsd" ];
   testopenbsd = mseteq openbsd [ "i686-openbsd" "x86_64-openbsd" ];
   testwindows = mseteq windows [ "i686-cygwin" "x86_64-cygwin" "i686-windows" "x86_64-windows" ];
-  testunix = mseteq unix (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ cygwin ++ redox);
+  testserenity = mseteq serenity [ "x86_64-serenity" ];
+  testunix = mseteq unix (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ cygwin ++ redox ++ serenity);
 })
 
 // {
