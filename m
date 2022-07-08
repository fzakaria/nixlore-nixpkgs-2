From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: better error when trying to order submodules and optionTypes
Date: Fri, 08 Jul 2022 11:52:06 +0000
Message-ID: <180701.patch.c31ae38cc6aa@nixpkgs.nixlore.dev>
In-Reply-To: <180701@nixpkgs.nixlore.dev>
References: <180701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180701/commits/c31ae38cc6aa7f4d720bffb447db4d05a3284605
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following contrived example:

    with lib; (evalModules {
      modules = [ {
        options.foo = mkOption {
          type = types.submodule { };
        };
        config.foo = mkBefore { };
      } ];
    }).config.foo

currently fails with `error: anonymous function at nixpkgs/lib/types.nix:608:33 called with unexpected argument 'priority'`.

This changes the error to `submodule definitions cannot be ordered`, and
similarly for `optionType`.
---
 lib/types.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 354714b28733..b9e1a6f38146 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -580,7 +580,8 @@ rec {
         else let
           # Prepares the type definitions for mergeOptionDecls, which
           # annotates submodules types with file locations
-          optionModules = map ({ value, file }:
+          optionModules = map ({ value, file, priority ? null }@args:
+            lib.throwIf (args ? priority) "optionType definitions cannot be ordered"
             {
               _file = file;
               # There's no way to merge types directly from the module system,
@@ -605,10 +606,12 @@ rec {
       let
         inherit (lib.modules) evalModules;
 
-        allModules = defs: map ({ value, file }:
-          if isAttrs value && shorthandOnlyDefinesConfig
-          then { _file = file; config = value; }
-          else { _file = file; imports = [ value ]; }
+        allModules = defs: map ({ value, file, priority ? null }@args:
+          lib.throwIf (args ? priority) "submodule definitions cannot be ordered" (
+            if isAttrs value && shorthandOnlyDefinesConfig
+            then { _file = file; config = value; }
+            else { _file = file; imports = [ value ]; }
+          )
         ) defs;
 
         base = evalModules {
