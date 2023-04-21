From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv: s/extraNativeBuildInputs/extraDepsBuildHost/
Date: Fri, 21 Apr 2023 20:19:51 +0000
Message-ID: <227502.patch.63fa336ab7a6@nixpkgs.nixlore.dev>
In-Reply-To: <227502@nixpkgs.nixlore.dev>
References: <227502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227502/commits/63fa336ab7a64cc44ad051b54488d171ba1eed0c
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 32 ++++++++++++++++----------------
 pkgs/stdenv/linux/default.nix  | 12 ++++++------
 pkgs/stdenv/native/default.nix | 12 ++++++------
 3 files changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 6cc6271eedbe..6fc4ec70c398 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -84,8 +84,8 @@ rec {
   stageFun = step: last: { shell ? "${bootstrapTools}/bin/bash"
                          , overrides ? (self: super: { })
                          , extraPreHook ? ""
-                         , extraNativeBuildInputs
-                         , extraBuildInputs
+                         , extraDepsBuildHost
+                         , extraDepsHostTarget
                          , libcxx
                          , allowedRequisites ? null
                          }:
@@ -148,9 +148,9 @@ rec {
       thisStdenv = import ../generic {
         name = "${name}-stdenv-darwin";
 
-        inherit config shell extraBuildInputs;
+        inherit config shell extraDepsHostTarget;
 
-        extraNativeBuildInputs = extraNativeBuildInputs ++ lib.optionals doUpdateAutoTools [
+        extraDepsBuildHost = extraDepsBuildHost ++ lib.optionals doUpdateAutoTools [
           last.pkgs.updateAutotoolsGnuConfigScriptsHook
           last.pkgs.gnu-config
         ];
@@ -364,8 +364,8 @@ rec {
       };
     };
 
-    extraNativeBuildInputs = [ ];
-    extraBuildInputs = [ ];
+    extraDepsBuildHost = [ ];
+    extraDepsHostTarget = [ ];
     libcxx = null;
   };
 
@@ -411,8 +411,8 @@ rec {
     in
     with prevStage; stageFun 1 prevStage {
       extraPreHook = "export NIX_CFLAGS_COMPILE+=\" -F${bootstrapTools}/Library/Frameworks\"";
-      extraNativeBuildInputs = [ ];
-      extraBuildInputs = [ pkgs.darwin.CF ];
+      extraDepsBuildHost = [ ];
+      extraDepsHostTarget = [ pkgs.darwin.CF ];
       libcxx = pkgs."${finalLlvmPackages}".libcxx;
 
       allowedRequisites =
@@ -469,8 +469,8 @@ rec {
         export PATH_LOCALE=${pkgs.darwin.locale}/share/locale
       '';
 
-      extraNativeBuildInputs = [ pkgs.xz ];
-      extraBuildInputs = [ pkgs.darwin.CF ];
+      extraDepsBuildHost = [ pkgs.xz ];
+      extraDepsHostTarget = [ pkgs.darwin.CF ];
       libcxx = pkgs."${finalLlvmPackages}".libcxx;
 
       allowedRequisites =
@@ -539,8 +539,8 @@ rec {
       # enables patchShebangs above. Unfortunately, patchShebangs ignores our $SHELL setting
       # and instead goes by $PATH, which happens to contain bootstrapTools. So it goes and
       # patches our shebangs back to point at bootstrapTools. This makes sure bash comes first.
-      extraNativeBuildInputs = with pkgs; [ xz ];
-      extraBuildInputs = [ pkgs.darwin.CF pkgs.bash ];
+      extraDepsBuildHost = with pkgs; [ xz ];
+      extraDepsHostTarget = [ pkgs.darwin.CF pkgs.bash ];
       libcxx = pkgs."${finalLlvmPackages}".libcxx;
 
       extraPreHook = ''
@@ -625,8 +625,8 @@ rec {
     in
     with prevStage; stageFun 4 prevStage {
       shell = "${pkgs.bash}/bin/bash";
-      extraNativeBuildInputs = with pkgs; [ xz ];
-      extraBuildInputs = [ pkgs.darwin.CF pkgs.bash ];
+      extraDepsBuildHost = with pkgs; [ xz ];
+      extraDepsHostTarget = [ pkgs.darwin.CF pkgs.bash ];
       libcxx = pkgs."${finalLlvmPackages}".libcxx;
 
       extraPreHook = ''
@@ -692,11 +692,11 @@ rec {
 
       cc = pkgs."${finalLlvmPackages}".libcxxClang;
 
-      extraNativeBuildInputs = lib.optionals localSystem.isAarch64 [
+      extraDepsBuildHost = lib.optionals localSystem.isAarch64 [
         pkgs.updateAutotoolsGnuConfigScriptsHook
       ];
 
-      extraBuildInputs = [ pkgs.darwin.CF ];
+      extraDepsHostTarget = [ pkgs.darwin.CF ];
 
       extraAttrs = {
         libc = pkgs.darwin.Libsystem;
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index e227b6850773..677c0728acb7 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -156,7 +156,7 @@ let
   # the bootstrap.  In all stages, we build an stdenv and the package
   # set that can be built with that stdenv.
   stageFun = prevStage:
-    { name, overrides ? (self: super: {}), extraNativeBuildInputs ? [] }:
+    { name, overrides ? (self: super: {}), extraDepsBuildHost ? [] }:
 
     let
 
@@ -165,7 +165,7 @@ let
         buildPlatform = localSystem;
         hostPlatform = localSystem;
         targetPlatform = localSystem;
-        inherit config extraNativeBuildInputs;
+        inherit config extraDepsBuildHost;
         preHook =
           ''
             # Don't patch #!/interpreter because it leads to retained
@@ -469,7 +469,7 @@ in
     };
 
     # `libtool` comes with obsolete config.sub/config.guess that don't recognize Risc-V.
-    extraNativeBuildInputs =
+    extraDepsBuildHost =
       lib.optional (localSystem.isRiscV) prevStage.updateAutotoolsGnuConfigScriptsHook;
   })
 
@@ -507,7 +507,7 @@ in
         passthru = a.passthru // { inherit (self) gmp mpfr libmpc isl; };
       });
     };
-    extraNativeBuildInputs = [ prevStage.patchelf ] ++
+    extraDepsBuildHost = [ prevStage.patchelf ] ++
       # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
       lib.optional (!localSystem.isx86 || localSystem.libc == "musl")
                    prevStage.updateAutotoolsGnuConfigScriptsHook;
@@ -562,7 +562,7 @@ in
         shell = self.bash + "/bin/bash";
       };
     };
-    extraNativeBuildInputs = [ prevStage.patchelf prevStage.xz ] ++
+    extraDepsBuildHost = [ prevStage.patchelf prevStage.xz ] ++
       # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
       lib.optional (!localSystem.isx86 || localSystem.libc == "musl")
                    prevStage.updateAutotoolsGnuConfigScriptsHook;
@@ -599,7 +599,7 @@ in
       initialPath =
         ((import ../generic/common-path.nix) {pkgs = prevStage;});
 
-      extraNativeBuildInputs = [ prevStage.patchelf ] ++
+      extraDepsBuildHost = [ prevStage.patchelf ] ++
         # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
         lib.optional (!localSystem.isx86 || localSystem.libc == "musl")
         prevStage.updateAutotoolsGnuConfigScriptsHook;
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index bae4ff2c93b2..719fcc18caad 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -66,7 +66,7 @@ let
     export lt_cv_deplibs_check_method=pass_all
   '';
 
-  extraNativeBuildInputsCygwin = [
+  extraDepsBuildHostCygwin = [
     ../cygwin/all-buildinputs-as-runtimedep.sh
     ../cygwin/wrap-exes-to-find-dlls.sh
   ] ++ (if system == "i686-cygwin" then [
@@ -78,7 +78,7 @@ let
   # A function that builds a "native" stdenv (one that uses tools in
   # /usr etc.).
   makeStdenv =
-    { cc, fetchurl, extraPath ? [], overrides ? (self: super: { }), extraNativeBuildInputs ? [] }:
+    { cc, fetchurl, extraPath ? [], overrides ? (self: super: { }), extraDepsBuildHost ? [] }:
 
     import ../generic {
       buildPlatform = localSystem;
@@ -94,9 +94,9 @@ let
         if system == "x86_64-cygwin" then prehookCygwin else
         prehookBase;
 
-      extraNativeBuildInputs = extraNativeBuildInputs ++
-        (if system == "i686-cygwin" then extraNativeBuildInputsCygwin else
-        if system == "x86_64-cygwin" then extraNativeBuildInputsCygwin else
+      extraDepsBuildHost = extraDepsBuildHost ++
+        (if system == "i686-cygwin" then extraDepsBuildHostCygwin else
+        if system == "x86_64-cygwin" then extraDepsBuildHostCygwin else
         []);
 
       initialPath = extraPath ++ path;
@@ -163,7 +163,7 @@ in
       inherit (prevStage.stdenv) cc fetchurl;
       extraPath = [ prevStage.xz ];
       overrides = self: super: { inherit (prevStage) xz; };
-      extraNativeBuildInputs = if localSystem.isLinux then [ prevStage.patchelf ] else [];
+      extraDepsBuildHost = if localSystem.isLinux then [ prevStage.patchelf ] else [];
     };
   })
 
