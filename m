From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_hardened: make hardened patchset less picky
Date: Wed, 22 Sep 2021 23:57:34 +0000
Message-ID: <139038.patch.596abda11bb4@nixpkgs.nixlore.dev>
In-Reply-To: <139038@nixpkgs.nixlore.dev>
References: <139038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139038/commits/596abda11bb456eae992ec3cf6443c976176e7f5
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardened patches include the root Makefile, so they can add the
-hardened1 string to the end of the version. Unfortunately, they include
a context string which causes them to always fail to match if the minor
version is bumped.

In some cases, it's possible to fuzzy-apply the old patchset against a
newer minor version of the kernel. To accommodate this, we use
patchutils (as from e.g. fetchpatch) to strip all the context lines
from the root Makefile's patch only. This is probably a little more
aggressive than necessary: we only really want to do this for the first
few lines in the Makefile, but this is easiest and there aren't usually
any other changes to the file.

We could also just drop the patch to the Makefile, but this would remove
the -hardened string entirely from the kernel build, which probably
isn't desirable.
---
 pkgs/os-specific/linux/kernel/patches.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index f41cedca0f69..03a84ea71df9 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -1,4 +1,4 @@
-{ lib, fetchpatch, fetchurl }:
+{ lib, fetchpatch, fetchurl, runCommand, patchutils }:
 
 {
   ath_regd_optional = rec {
@@ -47,9 +47,20 @@
   cpu-cgroup-v2 = import ./cpu-cgroup-v2-patches;
 
   hardened = let
-    mkPatch = kernelVersion: src: {
+    fixupPatch = name: patch: runCommand "${name}-fixup.patch" {
+      src = patch;
+      nativeBuildInputs = [ patchutils ];
+    } ''
+      # Drop all context lines for the root Makefile.
+      # This allows e.g. EXTRAVERSION to match without forcing a specific kernel version.
+      filterdiff -p 1 -x 'Makefile' $src > patch-no-makefile.patch
+      filterdiff -p 1 -i 'Makefile' $src > patch-only-makefile.patch
+      interdiff -U 0 /dev/null patch-only-makefile.patch > patch-only-makefile-no-context.patch
+      combinediff patch-only-makefile-no-context.patch patch-no-makefile.patch > $out
+    '';
+    mkPatch = kernelVersion: src: rec {
       name = lib.removeSuffix ".patch" src.name;
-      patch = fetchurl (lib.filterAttrs (k: v: k != "extra") src);
+      patch = fixupPatch name (fetchurl (lib.filterAttrs (k: v: k != "extra") src));
       extra = src.extra;
     };
     patches = builtins.fromJSON (builtins.readFile ./hardened/patches.json);
