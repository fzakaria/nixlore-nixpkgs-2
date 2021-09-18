From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib: Add attrsets.mainProgram
Date: Sat, 18 Sep 2021 12:55:07 +0000
Message-ID: <138418.patch.2ff08fa4d3af@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418/commits/2ff08fa4d3afce259ba4c32d305851d0f80119b9
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helper function provides the path to a package's main program, as a string.
It handles correctly multi-output packages, and relies on the package's
`meta.mainProgram` attribute.
---
 lib/attrsets.nix | 3 +++
 lib/default.nix  | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 31fddc59e20e..0b887efc0fd1 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -496,6 +496,9 @@ rec {
   getDev = getOutput "dev";
   getMan = getOutput "man";
 
+  /* Get a package's main executable's path */
+  mainProgram = pkg: "${getBin pkg}/bin/${pkg.meta.mainProgram}";
+
   /* Pick the outputs of packages to place in buildInputs */
   chooseDevOutputs = drvs: builtins.map getDev drvs;
 
diff --git a/lib/default.nix b/lib/default.nix
index bb99a1be8a8c..904fa3058f01 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -78,7 +78,7 @@ let
       genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs overrideExisting getOutput getBin
-      getLib getDev getMan chooseDevOutputs zipWithNames zip
+      getLib getDev getMan mainProgram chooseDevOutputs zipWithNames zip
       recurseIntoAttrs dontRecurseIntoAttrs cartesianProductOfSets;
     inherit (self.lists) singleton forEach foldr fold foldl foldl' imap0 imap1
       concatMap flatten remove findSingle findFirst any all count
