From: "Juan Ibiapina" <juanibiapina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ruby: refactor patchsets
Date: Fri, 28 Oct 2022 10:15:12 +0000
Message-ID: <198249.patch.cb4a0b749b57@nixpkgs.nixlore.dev>
In-Reply-To: <198249@nixpkgs.nixlore.dev>
References: <198249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198249/commits/cb4a0b749b57c9b335b9df576e73e54cd84103fa
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- move `useRailsExpress` up since it's used by all patches in all
  versions
- remove unused arguments
---
 pkgs/development/interpreters/ruby/default.nix   | 10 ++++++----
 pkgs/development/interpreters/ruby/patchsets.nix | 10 +++++-----
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index dc7594da17d9..686dac1ae00f 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -91,10 +91,12 @@ let
         enableParallelBuilding = true;
 
         patches =
-          (import ./patchsets.nix {
-            inherit patchSet useRailsExpress ops fetchpatch;
-            patchLevel = ver.patchLevel;
-          }).${ver.majMinTiny}
+          (ops useRailsExpress
+            (import ./patchsets.nix {
+              inherit patchSet;
+              version = ver.majMinTiny;
+            })
+          )
           ++ op (lib.versionOlder ver.majMin "3.1") ./do-not-regenerate-revision.h.patch
           ++ op (atLeast30 && useBaseRuby) ./do-not-update-gems-baseruby.patch
           ++ ops (!atLeast30 && rubygemsSupport) [
diff --git a/pkgs/development/interpreters/ruby/patchsets.nix b/pkgs/development/interpreters/ruby/patchsets.nix
index bdc4cf3690fe..f83361b5a02c 100644
--- a/pkgs/development/interpreters/ruby/patchsets.nix
+++ b/pkgs/development/interpreters/ruby/patchsets.nix
@@ -1,20 +1,20 @@
-{ patchSet, useRailsExpress, ops, patchLevel, fetchpatch }:
+{ patchSet, version }:
 
 {
-  "2.7.6" = ops useRailsExpress [
+  "2.7.6" = [
     "${patchSet}/patches/ruby/2.7/head/railsexpress/01-fix-with-openssl-dir-option.patch"
     "${patchSet}/patches/ruby/2.7/head/railsexpress/02-fix-broken-tests-caused-by-ad.patch"
     "${patchSet}/patches/ruby/2.7/head/railsexpress/03-improve-gc-stats.patch"
     "${patchSet}/patches/ruby/2.7/head/railsexpress/04-more-detailed-stacktrace.patch"
     "${patchSet}/patches/ruby/2.7/head/railsexpress/05-malloc-trim.patch"
   ];
-  "3.0.4" = ops useRailsExpress [
+  "3.0.4" = [
     "${patchSet}/patches/ruby/3.0/head/railsexpress/01-fix-with-openssl-dir-option.patch"
     "${patchSet}/patches/ruby/3.0/head/railsexpress/02-improve-gc-stats.patch"
     "${patchSet}/patches/ruby/3.0/head/railsexpress/03-malloc-trim.patch"
   ];
-  "3.1.2" = ops useRailsExpress [
+  "3.1.2" = [
     "${patchSet}/patches/ruby/3.1/head/railsexpress/01-improve-gc-stats.patch"
     "${patchSet}/patches/ruby/3.1/head/railsexpress/02-malloc-trim.patch"
   ];
-}
+}.${version}
