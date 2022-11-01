From: "Juan Ibiapina" <juanibiapina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: refactor extract patches out of the generic builder
Date: Tue, 01 Nov 2022 08:05:14 +0000
Message-ID: <198898.patch.d220d88533e9@nixpkgs.nixlore.dev>
In-Reply-To: <198898@nixpkgs.nixlore.dev>
References: <198898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198898/commits/d220d88533e95eb7aa31fdc0f4cf216e5dbc5221
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change moves the calculation of patches out of the generic builder,
which allows external callers of `mkRuby` to specify patches for any
ruby versions.
---
 .../development/interpreters/ruby/default.nix | 20 +++++++------
 .../interpreters/ruby/patchsets.nix           | 28 +++++++++----------
 2 files changed, 25 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index dc7594da17d9..f8db5c5acf33 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -11,14 +11,16 @@ let
   op = lib.optional;
   ops = lib.optionals;
   opString = lib.optionalString;
-  patchSet = import ./rvm-patchsets.nix { inherit fetchFromGitHub; };
   config = import ./config.nix { inherit fetchFromSavannah; };
   rubygems = import ./rubygems { inherit stdenv lib fetchurl; };
 
   # Contains the ruby version heuristics
   rubyVersion = import ./ruby-version.nix { inherit lib; };
 
-  generic = { version, sha256 }: let
+  rvmPatchsets = import ./rvm-patchsets.nix { inherit fetchFromGitHub; };
+  patchsets = import ./patchsets.nix { inherit rvmPatchsets; };
+
+  generic = { version, sha256, railsExpressPatches }: let
     ver = version;
     atLeast30 = lib.versionAtLeast ver.majMin "3.0";
     self = lib.makeOverridable (
@@ -91,10 +93,7 @@ let
         enableParallelBuilding = true;
 
         patches =
-          (import ./patchsets.nix {
-            inherit patchSet useRailsExpress ops fetchpatch;
-            patchLevel = ver.patchLevel;
-          }).${ver.majMinTiny}
+          (ops useRailsExpress railsExpressPatches)
           ++ op (lib.versionOlder ver.majMin "3.1") ./do-not-regenerate-revision.h.patch
           ++ op (atLeast30 && useBaseRuby) ./do-not-update-gems-baseruby.patch
           ++ ops (!atLeast30 && rubygemsSupport) [
@@ -259,18 +258,21 @@ in {
   mkRubyVersion = rubyVersion;
   mkRuby = generic;
 
-  ruby_2_7 = generic {
+  ruby_2_7 = generic rec {
     version = rubyVersion "2" "7" "6" "";
     sha256 = "042xrdk7hsv4072bayz3f8ffqh61i8zlhvck10nfshllq063n877";
+    railsExpressPatches = patchsets.${version.majMinTiny};
   };
 
-  ruby_3_0 = generic {
+  ruby_3_0 = generic rec {
     version = rubyVersion "3" "0" "4" "";
     sha256 = "0avj4g3s2839b2y4m6pk8kid74r8nj7k0qm2rsdcwjzhg8h7rd3h";
+    railsExpressPatches = patchsets.${version.majMinTiny};
   };
 
-  ruby_3_1 = generic {
+  ruby_3_1 = generic rec {
     version = rubyVersion "3" "1" "2" "";
     sha256 = "0gm84ipk6mrfw94852w5h7xxk2lqrxjbnlwb88svf0lz70933131";
+    railsExpressPatches = patchsets.${version.majMinTiny};
   };
 }
diff --git a/pkgs/development/interpreters/ruby/patchsets.nix b/pkgs/development/interpreters/ruby/patchsets.nix
index bdc4cf3690fe..060ba2a0fa26 100644
--- a/pkgs/development/interpreters/ruby/patchsets.nix
+++ b/pkgs/development/interpreters/ruby/patchsets.nix
@@ -1,20 +1,20 @@
-{ patchSet, useRailsExpress, ops, patchLevel, fetchpatch }:
+{ rvmPatchsets }:
 
 {
-  "2.7.6" = ops useRailsExpress [
-    "${patchSet}/patches/ruby/2.7/head/railsexpress/01-fix-with-openssl-dir-option.patch"
-    "${patchSet}/patches/ruby/2.7/head/railsexpress/02-fix-broken-tests-caused-by-ad.patch"
-    "${patchSet}/patches/ruby/2.7/head/railsexpress/03-improve-gc-stats.patch"
-    "${patchSet}/patches/ruby/2.7/head/railsexpress/04-more-detailed-stacktrace.patch"
-    "${patchSet}/patches/ruby/2.7/head/railsexpress/05-malloc-trim.patch"
+  "2.7.6" = [
+    "${rvmPatchsets}/patches/ruby/2.7/head/railsexpress/01-fix-with-openssl-dir-option.patch"
+    "${rvmPatchsets}/patches/ruby/2.7/head/railsexpress/02-fix-broken-tests-caused-by-ad.patch"
+    "${rvmPatchsets}/patches/ruby/2.7/head/railsexpress/03-improve-gc-stats.patch"
+    "${rvmPatchsets}/patches/ruby/2.7/head/railsexpress/04-more-detailed-stacktrace.patch"
+    "${rvmPatchsets}/patches/ruby/2.7/head/railsexpress/05-malloc-trim.patch"
   ];
-  "3.0.4" = ops useRailsExpress [
-    "${patchSet}/patches/ruby/3.0/head/railsexpress/01-fix-with-openssl-dir-option.patch"
-    "${patchSet}/patches/ruby/3.0/head/railsexpress/02-improve-gc-stats.patch"
-    "${patchSet}/patches/ruby/3.0/head/railsexpress/03-malloc-trim.patch"
+  "3.0.4" = [
+    "${rvmPatchsets}/patches/ruby/3.0/head/railsexpress/01-fix-with-openssl-dir-option.patch"
+    "${rvmPatchsets}/patches/ruby/3.0/head/railsexpress/02-improve-gc-stats.patch"
+    "${rvmPatchsets}/patches/ruby/3.0/head/railsexpress/03-malloc-trim.patch"
   ];
-  "3.1.2" = ops useRailsExpress [
-    "${patchSet}/patches/ruby/3.1/head/railsexpress/01-improve-gc-stats.patch"
-    "${patchSet}/patches/ruby/3.1/head/railsexpress/02-malloc-trim.patch"
+  "3.1.2" = [
+    "${rvmPatchsets}/patches/ruby/3.1/head/railsexpress/01-improve-gc-stats.patch"
+    "${rvmPatchsets}/patches/ruby/3.1/head/railsexpress/02-malloc-trim.patch"
   ];
 }
