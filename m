From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-lib.nix: fix evaluation with Nix
Date: Thu, 26 May 2022 12:52:51 +0000
Message-ID: <174725.patch.3d7155d11695@nixpkgs.nixlore.dev>
In-Reply-To: <174725@nixpkgs.nixlore.dev>
References: <174725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174725/commits/3d7155d116959569cc59a60adde357f99514931a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, release-haskell.nix and release-python.nix could only be
evaluated by Hydra.  But it's useful to be able to evaluate them with
Nix as well, for quick tests of changes to them.

The problem for evaluation with Nix was if a set of derivations (like
haskellPackages) containing a recurseForDerivations attribute was
passed to packagePlatforms, the result would have
recurseForDerivations = {}.  recurseForDerivations being set to a
non-boolean value causes an evaluation failure in Nix (a nasty one
too, without any backtrace).

We can't just remove recurseForDerivations in packagePlatforms,
because its value is important and removing it causes other evaluation
failures, so we have to make sure it's still set to its original value
after.  This also requires a change to _mapTestOnHelper, so that it
ignores the recurseForDerivations attribute of any package set passed
to it, so it doesn't try to find the meta.platforms of the
recurseForDerivations boolean.
---
 pkgs/top-level/release-lib.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index e066d191ef2b..83e8dc64bfa2 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -129,9 +129,10 @@ rec {
   mapTestOn = _mapTestOnHelper id null;
 
 
-  _mapTestOnHelper = f: crossSystem: mapAttrsRecursive
+  _mapTestOnHelper = f: crossSystem: packages: mapAttrsRecursive
     (path: metaPatterns: testOnCross crossSystem metaPatterns
-      (pkgs: f (getAttrFromPath path pkgs)));
+      (pkgs: f (getAttrFromPath path pkgs)))
+    (filterAttrsRecursive (name: _: name != "recurseForDerivations") packages);
 
 
   /* Similar to the testOn function, but with an additional 'crossSystem'
@@ -143,7 +144,7 @@ rec {
 
   /* Recursively map a (nested) set of derivations to an isomorphic
      set of meta.platforms values. */
-  packagePlatforms = mapAttrs (name: value:
+  packagePlatforms = packages: (mapAttrs (name: value:
       if isDerivation value then
         value.meta.hydraPlatforms
           or (value.meta.platforms or [ "x86_64-linux" ])
@@ -151,7 +152,9 @@ rec {
         packagePlatforms value
       else
         []
-    );
+    ) packages) // optionalAttrs (packages ? recurseForDerivations) {
+      inherit (packages) recurseForDerivations;
+    };
 
 
   /* Common platform groups on which to test packages. */
