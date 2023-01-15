From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add callPackageWithExtraSet
Date: Sun, 15 Jan 2023 19:54:05 +0000
Message-ID: <210970.patch.74b21e9e7352@nixpkgs.nixlore.dev>
In-Reply-To: <210970@nixpkgs.nixlore.dev>
References: <210970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210970/commits/74b21e9e7352dbd45f2bbee3b9d6cb17c1502498
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix |  4 +---
 pkgs/top-level/splice.nix       | 15 +++++++++++++++
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9d714468bff..da60268e0055 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15095,9 +15095,7 @@ with pkgs;
 
   llvmPackages_rocm = recurseIntoAttrs (callPackage ../development/compilers/llvm/rocm { });
 
-  lorri = callPackage ../tools/misc/lorri {
-    inherit (darwin.apple_sdk.frameworks) CoreServices Security;
-  };
+  lorri = callPackageWithExtraSet "darwin.apple_sdk.frameworks" ../tools/misc/lorri { };
 
   manticore = callPackage ../development/compilers/manticore { };
 
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index ce536aa1fd2f..8798dfd4b662 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -146,6 +146,21 @@ in
 
   newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // extra);
 
+  callPackageWithExtraSet = extraSetString:
+    let
+      set = (lib.attrByPath (lib.splitString "." extraSetString) (throw "extraSet should be a attrpath string relative to top-level") splicedPackages);
+
+      set' = builtins.removeAttrs set [
+        "callPackage"
+        "newScope"
+        "overrideScope"
+        "packages"
+      ];
+
+      newScope = extra: lib.callPackageWith (splicedPackages // extra);
+    in
+    newScope set';
+
   # prefill 2 fields of the function for convenience
   makeScopeWithSplicing = lib.makeScopeWithSplicing splicePackages pkgs.newScope;
 
