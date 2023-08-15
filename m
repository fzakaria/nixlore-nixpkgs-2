From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] gcc: do not use an old cross-compiler build a new native compiler
Date: Tue, 15 Aug 2023 08:58:06 +0000
Message-ID: <249301.patch.efcb5e18e982@nixpkgs.nixlore.dev>
In-Reply-To: <249301@nixpkgs.nixlore.dev>
References: <249301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249301/commits/efcb5e18e982923a1a1e735e340a2597b48d4df1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #244871

This commit checks for the following situation: we are
cross-building a native compiler (build!=(host==target)) using a
cross-compiler ((build==host)!=target) which is *older than* the
compiler being built.  We check both the cross-compiler itself as
well as the cross-compiler which was used to build the copy of
libgcc against which the target libc is linked.

This configuration often fails (see
https://github.com/NixOS/nixpkgs/issues/244871 for one example).

If you need to cross-build a newer-than-default-gcc-version native
compiler, you must first build a newer-than-default-gcc-version
cross-compiler.  Previously, the user had to figure out how to hack
in this upgrade on their own.  The code added by this commit inserts
the extra compiler build automatically.
---
 pkgs/top-level/all-packages.nix | 40 +++++++++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88742dfa0172..f5487809a74f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15736,7 +15736,7 @@ with pkgs;
     (lib.listToAttrs (map (version:
       let atLeast = lib.versionAtLeast version;
           attrName = "gcc${lib.replaceStrings ["."] [""] version}";
-          pkg = callPackage (../development/compilers/gcc + "/${version}") ({
+          pkg = (callPackage (../development/compilers/gcc + "/${version}") ({
             inherit noSysDirs;
             reproducibleBuild = true;
             profiledCompiler = false;
@@ -15761,7 +15761,43 @@ with pkgs;
           } // lib.optionalAttrs (atLeast "6" && !(atLeast "9")) {
             # gcc 10 is too strict to cross compile gcc <= 8
             stdenv = if (stdenv.targetPlatform != stdenv.buildPlatform) && stdenv.cc.isGNU then gcc7Stdenv else stdenv;
-          });
+
+          })).override (previousArgs:
+            let
+              inherit (previousArgs) stdenv libcCross;
+            in lib.optionalAttrs (!stdenv.buildPlatform.canExecute stdenv.targetPlatform &&
+                                  libcCross != null &&
+                                  (lib.versionOlder libcCross.passthru.libgcc.version version ||
+                                   lib.versionOlder stdenv.cc.cc.version version))
+            # The conditional above checks for the following situation: we are cross-building a
+            # native compiler (build!=(host==target)) using a cross-compiler ((build==host)!=target)
+            # which is *older than* the compiler being built.  We check both the cross-compiler
+            # itself as well as the cross-compiler which was used to build the copy of libgcc
+            # against which the target libc is linked.
+            #
+            # This configuration often fails (see https://github.com/NixOS/nixpkgs/issues/244871 for
+            # one example).  If you need to cross-build a newer-than-default-gcc-version native
+            # compiler, you must first build a newer-than-default-gcc-version cross-compiler.  The
+            # code below does that automatically.
+            (let
+              gcc = wrapCCWith {
+                cc = (pkgsHostTarget.gccWithoutTargetLibc.override {
+                  gcc_major_version = version;
+                }).cc;
+                bintools = binutilsNoLibc;
+                libc = binutilsNoLibc.libc;
+                extraPackages = [];
+              };
+              libcCross' = libcCross.override (previousArgs: {
+                libgcc = previousArgs.libgcc.override (previousArgs: {
+                  glibc = libcCross'.override { libgcc = null; };
+                  stdenvNoLibs = overrideCC previousArgs.stdenvNoLibs gcc;
+                  inherit gcc;
+                });
+              });
+            in {
+              libcCross = libcCross';
+            }));
       in lib.nameValuePair attrName (lowPrio (wrapCC pkg))
     ) [ "4.8" "4.9" "6" "7" "8" "9" "10" "11" "12" "13" ]))
     gcc48 gcc49 gcc6 gcc7 gcc8 gcc9 gcc10 gcc11 gcc12 gcc13;
