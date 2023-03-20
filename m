From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchpatch: add fetchpatchVersion to have version in function result and function
Date: Mon, 20 Mar 2023 15:29:51 +0000
Message-ID: <222215.patch.e0ea72aa9a94@nixpkgs.nixlore.dev>
In-Reply-To: <222215@nixpkgs.nixlore.dev>
References: <222215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222215/commits/e0ea72aa9a948ecf8118339313c71d701aef6a6b
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpatch/default.nix | 8 ++++++--
 pkgs/build-support/fetchpatch/tests.nix   | 2 +-
 pkgs/top-level/all-packages.nix           | 8 ++++++--
 3 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
index a3ca6685147d..b73a3589f943 100644
--- a/pkgs/build-support/fetchpatch/default.nix
+++ b/pkgs/build-support/fetchpatch/default.nix
@@ -4,7 +4,7 @@
 # often change with updating of git or cgit.
 # stripLen acts as the -p parameter when applying a patch.
 
-{ lib, fetchurl, patchutils }:
+{ lib, fetchurl, patchutils, fetchpatchVersion }:
 
 { relative ? null
 , stripLen ? 0
@@ -14,6 +14,7 @@
 , includes ? []
 , revert ? false
 , postFetch ? ""
+, passthru ? {}
 , ...
 }@args:
 let
@@ -87,7 +88,10 @@ fetchurl ({
     ${patchutils}/bin/interdiff "$out" /dev/null > "$tmpfile"
     mv "$tmpfile" "$out"
   '' + postFetch;
+
+  passthru = { inherit fetchpatchVersion; } // passthru;
+
 } // builtins.removeAttrs args [
   "relative" "stripLen" "decode" "extraPrefix" "excludes" "includes" "revert"
-  "postFetch"
+  "postFetch" "passthru"
 ])
diff --git a/pkgs/build-support/fetchpatch/tests.nix b/pkgs/build-support/fetchpatch/tests.nix
index 0a27f1bc70e7..78fcb2e80b7b 100644
--- a/pkgs/build-support/fetchpatch/tests.nix
+++ b/pkgs/build-support/fetchpatch/tests.nix
@@ -1,7 +1,7 @@
 { testers, fetchpatch, ... }:
 
 let
-  isFetchpatch2 = fetchpatch.version == 2;
+  isFetchpatch2 = fetchpatch.fetchpatchVersion == 2;
 in
 
 {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd5b476b01fb..5ed421fc97c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -870,16 +870,20 @@ with pkgs;
   fetchpatch = callPackage ../build-support/fetchpatch {
     # 0.3.4 would change hashes: https://github.com/NixOS/nixpkgs/issues/25154
     patchutils = buildPackages.patchutils_0_3_3;
+    fetchpatchVersion = 1;
   } // {
     tests = pkgs.tests.fetchpatch;
-    version = 1;
+    # must be duplicated to have the version in the function result and the function
+    fetchpatchVersion = 1;
   };
 
   fetchpatch2 = callPackage ../build-support/fetchpatch {
     patchutils = buildPackages.patchutils_0_4_2;
+    fetchpatchVersion = 2;
   } // {
     tests = pkgs.tests.fetchpatch2;
-    version = 2;
+    # must be duplicated to have the version in the function result and the function
+    fetchpatchVersion = 2;
   };
 
   fetchs3 = callPackage ../build-support/fetchs3 { };
