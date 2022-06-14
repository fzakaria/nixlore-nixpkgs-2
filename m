From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/types: Simplify submoduleWith shorthandOnlyDefinesConfig handling
Date: Tue, 14 Jun 2022 15:11:53 +0000
Message-ID: <177656.patch.907627f65635@nixpkgs.nixlore.dev>
In-Reply-To: <177656@nixpkgs.nixlore.dev>
References: <177656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177656/commits/907627f6563546c6304703cab94b8cc60b06a12d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module system already uses the parent module's _file as a fallback,
so we don't need to inject the file in a weird way
---
 lib/types.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 147b92f784c9..977dd313cf86 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -580,19 +580,10 @@ rec {
       let
         inherit (lib.modules) evalModules;
 
-        shorthandToModule = if shorthandOnlyDefinesConfig == false
-          then value: value
-          else value: { config = value; };
-
         allModules = defs: imap1 (n: { value, file }:
-          if isFunction value
-          then setFunctionArgs
-                (args: lib.modules.unifyModuleSyntax file "${toString file}-${toString (n + extensionOffset)}" (value args))
-                (functionArgs value)
-          else if isAttrs value
-          then
-            lib.modules.unifyModuleSyntax file "${toString file}-${toString (n + extensionOffset)}" (shorthandToModule value)
-          else value
+          if isAttrs value && shorthandOnlyDefinesConfig
+          then { _file = file; config = value; }
+          else { _file = file; imports = [ value ]; }
         ) defs;
 
         base = evalModules {
