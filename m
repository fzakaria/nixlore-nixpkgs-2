From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add toApp
Date: Sun, 16 Aug 2020 19:08:44 +0000
Message-ID: <95615.patch.2e35dc3ca193@nixpkgs.nixlore.dev>
In-Reply-To: <95615@nixpkgs.nixlore.dev>
References: <95615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95615/commits/2e35dc3ca193f9cc95deae981839afbcca782778
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce the same logic as in `nix run`, but accessible as a nix
function.
---
 lib/attrsets.nix | 25 +++++++++++++++++++++++++
 lib/default.nix  |  2 +-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index d91d7a0cd47e..f381c1dd048c 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -488,6 +488,31 @@ rec {
   dontRecurseIntoAttrs =
     attrs: attrs // { recurseForDerivations = false; };
 
+  /* Heuristic that maps an 'app' or derivation to a binary path.
+
+     If 'pkg' is of type 'app', it outputs the 'program'
+
+     If 'pkg' is a derivation, it outputs the path to
+     '${drv}/bin/${drv.pname}' (simplified)
+
+     This copies the logic of `nix run` that lives in the nix src/nix/app.cc
+     file.
+
+     Example:
+       toApp pkgs.bash
+       => "/nix/store/vwcxfvl2p0rnw2w6lqa2ax0wbcahlsss-bash-interactive-4.4-p23/bin/bash"
+  */
+  toApp = pkg:
+    let
+      outPath = pkg.outPath;
+      name = pkg.name;
+      type = pkg.type;
+    in
+    if type == "app" then pkg.program
+    else if type == "derivation" then
+      "${outPath}/bin/${(builtins.parseDrvName name).name}"
+    else throw "unsupported type '${type}'";
+
   /*** deprecated stuff ***/
 
   zipWithNames = zipAttrsWithNames;
diff --git a/lib/default.nix b/lib/default.nix
index 43b9ab5930c4..77c51c3509cf 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -78,7 +78,7 @@ let
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs overrideExisting getOutput getBin
       getLib getDev getMan chooseDevOutputs zipWithNames zip
-      recurseIntoAttrs dontRecurseIntoAttrs;
+      recurseIntoAttrs dontRecurseIntoAttrs toApp;
     inherit (lists) singleton forEach foldr fold foldl foldl' imap0 imap1
       concatMap flatten remove findSingle findFirst any all count
       optional optionals toList range partition zipListsWith zipLists
