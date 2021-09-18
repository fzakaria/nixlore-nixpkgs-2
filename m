From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.attrsets.mainProgram: Use package name if meta.mainProgram unset
Date: Sat, 18 Sep 2021 12:55:09 +0000
Message-ID: <138418.patch.c8dad1cdc37e@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418/commits/c8dad1cdc37e8fe29a890d20ef720548ffc66409
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This behaviour is the same as `nix run`; thanks to @alyssais for the
suggestion.
---
 lib/attrsets.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 0b887efc0fd1..f35a7f90c2eb 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -497,7 +497,8 @@ rec {
   getMan = getOutput "man";
 
   /* Get a package's main executable's path */
-  mainProgram = pkg: "${getBin pkg}/bin/${pkg.meta.mainProgram}";
+  mainProgram = pkg:
+    "${getBin pkg}/bin/${pkg.meta.mainProgram or (lib.getName pkg)}";
 
   /* Pick the outputs of packages to place in buildInputs */
   chooseDevOutputs = drvs: builtins.map getDev drvs;
