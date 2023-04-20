From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kludgey detection for isOfBorg until it is updated to do so itself
Date: Thu, 20 Apr 2023 21:30:26 +0000
Message-ID: <227342.patch.222f52ad0c03@nixpkgs.nixlore.dev>
In-Reply-To: <227342@nixpkgs.nixlore.dev>
References: <227342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227342/commits/222f52ad0c03cc585f366e33ce858b686eebc92a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix                       | 34 +++++++++++++++----------
 pkgs/stdenv/generic/make-derivation.nix |  3 ++-
 pkgs/top-level/impure.nix               |  6 +++++
 3 files changed, 28 insertions(+), 15 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 78a74af41242..f1a279c609aa 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -9,6 +9,12 @@ with import ../lib;
 with import ../pkgs/top-level/release-lib.nix { inherit supportedSystems; };
 
 let
+  nixpkgsFun = args: import ./..
+    (
+      { inherit system; }
+      # TODO: have OfBorg set inOfBorg correctly, then remove this hack
+      // lib.optionalAttrs (nixpkgs.revCount == 999999) { config.inOfBorg = true; }
+      // args);
 
   version = fileContents ../.version;
   versionSuffix =
@@ -21,7 +27,7 @@ let
   allTestsForSystem = system:
     import ./tests/all-tests.nix {
       inherit system;
-      pkgs = import ./.. { inherit system; };
+      pkgs = nixpkgsFun { };
       callTest = config: {
         ${system} = hydraJob config.test;
       };
@@ -31,7 +37,7 @@ let
       allDrivers =
         import ./tests/all-tests.nix {
         inherit system;
-        pkgs = import ./.. { inherit system; };
+        pkgs = nixpkgsFun { };
         callTest = config: {
           ${system} = hydraJob config.driver;
         };
@@ -41,7 +47,7 @@ let
   allTests =
     foldAttrs recursiveUpdate {} (map allTestsForSystem supportedSystems);
 
-  pkgs = import ./.. { system = "x86_64-linux"; };
+  pkgs = nixpkgsFun { system = "x86_64-linux"; };
 
 
   versionModule =
@@ -54,7 +60,7 @@ let
   makeIso =
     { module, type, system, ... }:
 
-    with import ./.. { inherit system; };
+    with nixpkgsFun { };
 
     hydraJob ((import lib/eval-config.nix {
       inherit system;
@@ -67,7 +73,7 @@ let
   makeSdImage =
     { module, system, ... }:
 
-    with import ./.. { inherit system; };
+    with nixpkgsFun { };
 
     hydraJob ((import lib/eval-config.nix {
       inherit system;
@@ -78,7 +84,7 @@ let
   makeSystemTarball =
     { module, maintainers ? ["viric"], system }:
 
-    with import ./.. { inherit system; };
+    with nixpkgsFun { };
 
     let
 
@@ -224,7 +230,7 @@ in rec {
   # A bootable VirtualBox virtual appliance as an OVA file (i.e. packaged OVF).
   ova = forMatchingSystems [ "x86_64-linux" ] (system:
 
-    with import ./.. { inherit system; };
+    with nixpkgsFun { };
 
     hydraJob ((import lib/eval-config.nix {
       inherit system;
@@ -238,7 +244,7 @@ in rec {
 
   # KVM image for proxmox in VMA format
   proxmoxImage = forMatchingSystems [ "x86_64-linux" ] (system:
-    with import ./.. { inherit system; };
+    with nixpkgsFun { };
 
     hydraJob ((import lib/eval-config.nix {
       inherit system;
@@ -250,7 +256,7 @@ in rec {
 
   # LXC tarball for proxmox
   proxmoxLXC = forMatchingSystems [ "x86_64-linux" ] (system:
-    with import ./.. { inherit system; };
+    with nixpkgsFun { };
 
     hydraJob ((import lib/eval-config.nix {
       inherit system;
@@ -263,7 +269,7 @@ in rec {
   # A disk image that can be imported to Amazon EC2 and registered as an AMI
   amazonImage = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (system:
 
-    with import ./.. { inherit system; };
+    with nixpkgsFun { };
 
     hydraJob ((import lib/eval-config.nix {
       inherit system;
@@ -277,7 +283,7 @@ in rec {
   );
   amazonImageZfs = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (system:
 
-    with import ./.. { inherit system; };
+    with nixpkgsFun { };
 
     hydraJob ((import lib/eval-config.nix {
       inherit system;
@@ -295,7 +301,7 @@ in rec {
   # automatic sizing without blocking the channel.
   amazonImageAutomaticSize = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (system:
 
-    with import ./.. { inherit system; };
+    with nixpkgsFun { };
 
     hydraJob ((import lib/eval-config.nix {
       inherit system;
@@ -312,7 +318,7 @@ in rec {
   # An image that can be imported into lxd and used for container creation
   lxdImage = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (system:
 
-    with import ./.. { inherit system; };
+    with nixpkgsFun { };
 
     hydraJob ((import lib/eval-config.nix {
       inherit system;
@@ -328,7 +334,7 @@ in rec {
   # Metadata for the lxd image
   lxdMeta = forMatchingSystems [ "x86_64-linux" "aarch64-linux" ] (system:
 
-    with import ./.. { inherit system; };
+    with nixpkgsFun { };
 
     hydraJob ((import lib/eval-config.nix {
       inherit system;
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 69ce069df189..bfb2055aaec7 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -553,13 +553,14 @@ else let
                       else true);
           # gross hack, remove when ofborg is fixed
           inOfBorg =
+            (config.inOfBorg or false) ||
             lib.strings.hasSuffix ".gc-of-borg-stats.json"
               (builtins.getEnv "NIX_SHOW_STATS_PATH");
         in
           # TODO: have Hydra and OfBorg `import check-meta.nix` and
           # apply it to `pkg`, rather than embedding this value in
           # pkg.meta.
-          if inOfBorg || (config.inHydra or false)
+          if inOfBorg || (config.inHydra or false) || !(config.checkMeta or true)
           then valid
           else lib.warn message valid;
     };
diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index 4d847e280f4b..ccd482225e00 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -86,4 +86,10 @@ assert args ? system -> !(args ? localSystem);
 
 import ./. (builtins.removeAttrs args [ "system" ] // {
   inherit config overlays localSystem;
+} // {
+  # TODO: have OfBorg set inOfBorg correctly, then remove this hack
+  config = config // (if config.revCount or 0 == 999999 then {
+    inOfBorg = true;
+  } else { });
 })
+
