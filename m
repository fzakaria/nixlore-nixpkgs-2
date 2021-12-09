From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] pkgs/stdenv: remove unused bindings
Date: Thu, 09 Dec 2021 17:46:57 +0000
Message-ID: <149892.patch.00cc1b859548@nixpkgs.nixlore.dev>
In-Reply-To: <149892@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892/commits/00cc1b859548a9d74554dac4a987790cd61a5b69
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix                         |  8 ++++----
 pkgs/stdenv/darwin/default.nix                   | 14 +++++++-------
 pkgs/stdenv/darwin/make-bootstrap-tools.nix      |  7 +++----
 pkgs/stdenv/freebsd/default.nix                  |  2 +-
 pkgs/stdenv/generic/check-meta.nix               | 10 +++++-----
 pkgs/stdenv/generic/default.nix                  |  2 +-
 pkgs/stdenv/linux/default.nix                    | 10 +++++-----
 pkgs/stdenv/linux/make-bootstrap-tools-cross.nix |  2 +-
 pkgs/stdenv/linux/make-bootstrap-tools.nix       |  2 +-
 pkgs/stdenv/native/default.nix                   |  4 ++--
 pkgs/stdenv/nix/default.nix                      |  2 +-
 11 files changed, 31 insertions(+), 32 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 9884c219ff60..cbf7192988b4 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -167,8 +167,8 @@ rec {
      # remove all maintainers.
      defaultStdenv = replaceMaintainersField allStdenvs.stdenv pkgs [];
   */
-  replaceMaintainersField = stdenv: pkgs: maintainers:
-    stdenv.override (old: {
+  replaceMaintainersField = stdenv: _pkgs: maintainers:
+    stdenv.override (_old: {
       mkDerivationFromStdenv = overrideMkDerivationResult (pkg:
         lib.recursiveUpdate pkg { meta.maintainers = maintainers; });
     });
@@ -178,7 +178,7 @@ rec {
      license name.
   */
   traceDrvLicenses = stdenv:
-    stdenv.override (old: {
+    stdenv.override (_old: {
       mkDerivationFromStdenv = overrideMkDerivationResult (pkg:
         let
           printDrvPath = val: let
@@ -209,7 +209,7 @@ rec {
      feature of ~/.config/nixpkgs/config.nix .
   */
   validateLicenses = licensePred: stdenv:
-    stdenv.override (old: {
+    stdenv.override (_old: {
       mkDerivationFromStdenv = overrideMkDerivationResult (pkg:
         let
           drv = builtins.unsafeDiscardStringContext pkg.drvPath;
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index a6f927c287da..cfa103722b6c 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -82,7 +82,7 @@ rec {
   });
 
   stageFun = step: last: { shell ? "${bootstrapTools}/bin/bash"
-                         , overrides ? (self: super: { })
+                         , overrides ? (_self: _super: { })
                          , extraPreHook ? ""
                          , extraNativeBuildInputs
                          , extraBuildInputs
@@ -529,7 +529,7 @@ rec {
 
   stage3 = prevStage:
     let
-      persistent = self: super: with prevStage; {
+      persistent = _self: super: with prevStage; {
         inherit
           patchutils m4 scons flex perl bison unifdef unzip openssl python3
           gettext sharutils libarchive pkg-config groff bash subversion
@@ -606,7 +606,7 @@ rec {
 
   stage4 = prevStage:
     let
-      persistent = self: super: with prevStage; {
+      persistent = _self: super: with prevStage; {
         inherit
           gnumake gzip gnused bzip2 gawk ed xz patch bash python3
           ncurses libffi zlib gmp pcre gnugrep cmake
@@ -627,7 +627,7 @@ rec {
               clang-unwrapped-all-outputs = pkgs."${finalLlvmPackages}".clang-unwrapped-all-outputs.override { llvm = llvmSelf.llvm; };
               libllvm = pkgs."${finalLlvmPackages}".libllvm.override { inherit libxml2; };
             });
-            libraries = super."${finalLlvmPackages}".libraries.extend (llvmSelf: _: {
+            libraries = super."${finalLlvmPackages}".libraries.extend (_llvmSelf: _: {
               inherit (pkgs."${finalLlvmPackages}") libcxx libcxxabi compiler-rt;
             });
           in
@@ -662,7 +662,7 @@ rec {
     let
       doSign = localSystem.isAarch64;
       pkgs = prevStage;
-      persistent = self: super: with prevStage; {
+      persistent = _self: super: with prevStage; {
         inherit
           gnumake gzip gnused bzip2 gawk ed xz patch bash
           ncurses libffi zlib gmp pcre gnugrep
@@ -679,7 +679,7 @@ rec {
         # Need to get rid of these when cross-compiling.
         "${finalLlvmPackages}" = super."${finalLlvmPackages}" // (
           let
-            tools = super."${finalLlvmPackages}".tools.extend (_: super: {
+            tools = super."${finalLlvmPackages}".tools.extend (_: _super: {
               inherit (pkgs."${finalLlvmPackages}") llvm clang-unwrapped;
             });
             libraries = super."${finalLlvmPackages}".libraries.extend (_: _: {
@@ -796,7 +796,7 @@ rec {
       ] ++ lib.optional useAppleSDKLibs objc4
       ++ lib.optionals doSign [ postLinkSignHook sigtool signingUtils ]);
 
-      overrides = lib.composeExtensions persistent (self: super: {
+      overrides = lib.composeExtensions persistent (_self: super: {
         darwin = super.darwin.overrideScope (_: superDarwin: {
           inherit (prevStage.darwin) CF darwin-stubs;
           xnu = superDarwin.xnu.override { inherit (prevStage) python3; };
diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index 9bbdcbf81d5a..ba3e86a2b868 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -15,9 +15,8 @@ in with import pkgspath ({ inherit system; } // cross // custom-bootstrap);
 
 let
   llvmPackages = llvmPackages_11;
-  storePrefixLen = builtins.stringLength builtins.storeDir;
 in rec {
-  coreutils_ = coreutils.override (args: {
+  coreutils_ = coreutils.override (_args: {
     # We want coreutils without ACL support.
     aclSupport = false;
     # Cannot use a single binary build, or it gets dynamically linked against gmp.
@@ -27,10 +26,10 @@ in rec {
   cctools_ = darwin.cctools;
 
   # Avoid debugging larger changes for now.
-  bzip2_ = bzip2.override (args: { linkStatic = true; });
+  bzip2_ = bzip2.override (_args: { linkStatic = true; });
 
   # Avoid messing with libkrb5 and libnghttp2.
-  curl_ = curlMinimal.override (args: { gssSupport = false; http2Support = false; });
+  curl_ = curlMinimal.override (_args: { gssSupport = false; http2Support = false; });
 
   build = stdenv.mkDerivation {
     name = "stdenv-bootstrap-tools";
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index ddcdc6a66e08..2f341c63549d 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -210,7 +210,7 @@ in
       shell = "${bootstrapTools}/bin/bash";
       fetchurlBoot = null;
       cc = null;
-      overrides = self: super: {
+      overrides = _self: _super: {
       };
     };
   })
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 8ad5fa6b89bd..cc92e716eb4e 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -61,7 +61,7 @@ let
   #   allowUnfree = false;
   #   allowUnfreePredicate = (x: pkgs.lib.hasPrefix "vscode" x.name);
   # }
-  allowUnfreePredicate = config.allowUnfreePredicate or (x: false);
+  allowUnfreePredicate = config.allowUnfreePredicate or (_x: false);
 
   # Check whether unfree packages are allowed and if not, whether the
   # package has an unfree license and is not explicitely allowed by the
@@ -85,12 +85,12 @@ let
 
   remediation = {
     unfree = remediate_allowlist "Unfree" remediate_unfree_predicate;
-    broken = remediate_allowlist "Broken" (x: "");
-    unsupported = remediate_allowlist "UnsupportedSystem" (x: "");
-    blocklisted = x: "";
+    broken = remediate_allowlist "Broken" (_x: "");
+    unsupported = remediate_allowlist "UnsupportedSystem" (_x: "");
+    blocklisted = _x: "";
     insecure = remediate_insecure;
     broken-outputs = remediateOutputsToInstall;
-    unknown-meta = x: "";
+    unknown-meta = _x: "";
   };
   remediation_env_var = allow_attr: {
     Unfree = "NIXPKGS_ALLOW_UNFREE";
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 4fb98e5e8013..fc8bd23aabb9 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -10,7 +10,7 @@ argsStdenv@{ name ? "stdenv", preHook ? "", initialPath
   hasCC ? cc != null, cc
 
 , shell
-, allowedRequisites ? null, extraAttrs ? {}, overrides ? (self: super: {}), config
+, allowedRequisites ? null, extraAttrs ? {}, overrides ? (_self: _super: {}), config
 
 , # The `fetchurl' to use for downloading curl and its dependencies
   # (see all-packages.nix).
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index d2c28b97ff93..fed67d6c191e 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -80,7 +80,7 @@ let
   # the bootstrap.  In all stages, we build an stdenv and the package
   # set that can be built with that stdenv.
   stageFun = prevStage:
-    { name, overrides ? (self: super: {}), extraNativeBuildInputs ? [] }:
+    { name, overrides ? (_self: _super: {}), extraNativeBuildInputs ? [] }:
 
     let
 
@@ -148,7 +148,7 @@ in
   (prevStage: stageFun prevStage {
     name = "bootstrap-stage0";
 
-    overrides = self: super: {
+    overrides = self: _super: {
       # We thread stage0's stdenv through under this name so downstream stages
       # can use it for wrapping gcc too. This way, downstream stages don't need
       # to refer to this stage directly, which violates the principle that each
@@ -202,7 +202,7 @@ in
     name = "bootstrap-stage1";
 
     # Rebuild binutils to use from stage2 onwards.
-    overrides = self: super: {
+    overrides = _self: super: {
       binutils-unwrapped = super.binutils-unwrapped.override {
         gold = false;
       };
@@ -232,7 +232,7 @@ in
         ccWrapperStdenv
         gcc-unwrapped coreutils gnugrep
         perl gnum4 bison;
-      dejagnu = super.dejagnu.overrideAttrs (a: { doCheck = false; } );
+      dejagnu = super.dejagnu.overrideAttrs (_a: { doCheck = false; } );
 
       # We need libidn2 and its dependency libunistring as glibc dependency.
       # To avoid the cycle, we build against bootstrap libc, nuke references,
@@ -424,7 +424,7 @@ in
           ++ lib.optionals (!localSystem.isx86 || localSystem.libc == "musl")
             [ prevStage.updateAutotoolsGnuConfigScriptsHook prevStage.gnu-config ];
 
-      overrides = self: super: {
+      overrides = _self: super: {
         inherit (prevStage)
           gzip bzip2 xz bash coreutils diffutils findutils gawk
           gnumake gnused gnutar gnugrep gnupatch patchelf
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index 9fc2300b6efa..cc373614c6bb 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -6,7 +6,7 @@ let
     inherit crossSystem;
   };
   lib = import ../../../lib;
-in lib.mapAttrs (n: make) (with lib.systems.examples; {
+in lib.mapAttrs (_n: make) (with lib.systems.examples; {
   armv5tel   = sheevaplug;
   scaleway   = scaleway-c1;
   pogoplug4  = pogoplug4;
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 84b63e7b8fd0..84ee07c27474 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -8,7 +8,7 @@ let
 in with pkgs; rec {
 
 
-  coreutilsMinimal = coreutils.override (args: {
+  coreutilsMinimal = coreutils.override (_args: {
     # We want coreutils without ACL/attr support.
     aclSupport = false;
     attrSupport = false;
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 87862b84bc1b..977549e23817 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -78,7 +78,7 @@ let
   # A function that builds a "native" stdenv (one that uses tools in
   # /usr etc.).
   makeStdenv =
-    { cc, fetchurl, extraPath ? [], overrides ? (self: super: { }), extraNativeBuildInputs ? [] }:
+    { cc, fetchurl, extraPath ? [], overrides ? (_self: _super: { }), extraNativeBuildInputs ? [] }:
 
     import ../generic {
       buildPlatform = localSystem;
@@ -162,7 +162,7 @@ in
     stdenv = makeStdenv {
       inherit (prevStage.stdenv) cc fetchurl;
       extraPath = [ prevStage.xz ];
-      overrides = self: super: { inherit (prevStage) xz; };
+      overrides = _self: _super: { inherit (prevStage) xz; };
       extraNativeBuildInputs = if localSystem.isLinux then [ prevStage.patchelf ] else [];
     };
   })
diff --git a/pkgs/stdenv/nix/default.nix b/pkgs/stdenv/nix/default.nix
index 2fb19992bc1e..f56be30eb965 100644
--- a/pkgs/stdenv/nix/default.nix
+++ b/pkgs/stdenv/nix/default.nix
@@ -38,7 +38,7 @@ bootStages ++ [
 
       fetchurlBoot = prevStage.stdenv.fetchurlBoot;
 
-      overrides = self: super: {
+      overrides = _self: _super: {
         inherit cc;
         inherit (cc) binutils;
         inherit (prevStage)
