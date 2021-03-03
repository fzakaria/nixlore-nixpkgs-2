From: "Nicolas Berbiche" <nicolas@normie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: provide error message when imports contains a list
Date: Wed, 03 Mar 2021 06:25:43 +0000
Message-ID: <114955.patch.810c9c6a0ea9@nixpkgs.nixlore.dev>
In-Reply-To: <114955@nixpkgs.nixlore.dev>
References: <114955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114955/commits/810c9c6a0ea9a021426acf8ae3f2bcfbde545ef7
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index 04b65d791b58..fb6fe48395de 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -23,6 +23,7 @@ let
     isAttrs
     isBool
     isFunction
+    isList
     isString
     length
     mapAttrs
@@ -188,6 +189,9 @@ rec {
       loadModule = args: fallbackFile: fallbackKey: m:
         if isFunction m || isAttrs m then
           unifyModuleSyntax fallbackFile fallbackKey (applyIfFunction fallbackKey m args)
+        else if isList m then
+          let defs = [{ file = fallbackFile; value = m; }]; in
+          throw "Module imports can't be nested lists. Perhaps you meant to remove one level of lists? Definitions: ${showDefs defs}"
         else unifyModuleSyntax (toString m) (toString m) (applyIfFunction (toString m) (import m) args);
 
       /*
