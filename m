From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/types: Simplify submoduleWith shorthandOnlydefinesConfig handling
Date: Sun, 27 Sep 2020 15:29:57 +0000
Message-ID: <98952.patch.29d194de0fc6@nixpkgs.nixlore.dev>
In-Reply-To: <98952@nixpkgs.nixlore.dev>
References: <98952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98952/commits/29d194de0fc600083db1b4a0ee8cfaaacc9b91c0
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module system already uses the parent modules _type as a fallback,
so we don't need to inject the file in a weird way

With a future commit that allows passing custom lib versions, this will
also allow usage of older nixpkgs versions that don't have
aa613427b7ec84ddb9f07c21482dbdc6c169855d yet
---
 lib/types.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 77105740bc23..93b42c89c2d6 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -414,15 +414,10 @@ rec {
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
