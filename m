From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Add packageTests
Date: Sat, 28 Aug 2021 08:34:30 +0000
Message-ID: <136022.patch.87b3740d66b3@nixpkgs.nixlore.dev>
In-Reply-To: <136022@nixpkgs.nixlore.dev>
References: <136022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136022/commits/87b3740d66b369e4e447f3fcb58a657a268f213d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index deee409c6faf..6b34e7e18541 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -119,6 +119,24 @@ with pkgs;
     callTest = t: t.test;
   };
 
+  ### Traversal for package tests
+
+  # Whereas most tests can be run with `nix-build -A my-package.tests`, this
+  # does not work for tests on a __functor attrset.
+  # TODO: enable these on hydra.nixos.org?
+  packageTests = let
+    getTests = attrs:
+      if builtins.typeOf attrs != "set"
+      then {}
+      else if lib.isDerivation attrs
+        then lib.recurseIntoAttrs attrs.tests or {}
+        else if attrs?__functor
+        then lib.recurseIntoAttrs attrs.tests or {}
+        else lib.mapAttrs (k: if k == "recurseForDerivations" then v: v else getTests) attrs;
+    in
+      getTests pkgs;
+
+
   ### BUILD SUPPORT
 
   auditBlasHook = makeSetupHook
