From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/types: Simplify submoduleWith shorthandOnlyDefinesConfig handling
Date: Sat, 09 Jan 2021 06:55:54 +0000
Message-ID: <108833.patch.e1aa9a8ab5e3@nixpkgs.nixlore.dev>
In-Reply-To: <108833@nixpkgs.nixlore.dev>
References: <108833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108833/commits/e1aa9a8ab5e39838dc110b663e89658ca1e83c37
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module system already uses the parent modules _type as a fallback,
so we don't need to inject the file in a weird way
---
 lib/types.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index ee891f8231b6..cbf82a3760ed 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -467,15 +467,10 @@ rec {
       let
         inherit (lib.modules) evalModules;
 
-        coerce = unify: value: if isFunction value
-          then setFunctionArgs (args: unify (value args)) (functionArgs value)
-          else unify (if shorthandOnlyDefinesConfig then { config = value; } else value);
-
         allModules = defs: modules ++ imap1 (n: { value, file }:
-          if isAttrs value || isFunction value then
-            # Annotate the value with the location of its definition for better error messages
-            coerce (lib.modules.unifyModuleSyntax file "${toString file}-${toString n}") value
-          else value
+          if isAttrs value && shorthandOnlyDefinesConfig
+          then { _file = file; config = value; }
+          else { _file = file; imports = [ value ]; }
         ) defs;
 
         freeformType = (evalModules {
