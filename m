From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: allow changing the name of `name`
Date: Tue, 28 Feb 2023 14:19:56 +0000
Message-ID: <218812.patch.13383f1e23d8@nixpkgs.nixlore.dev>
In-Reply-To: <218812@nixpkgs.nixlore.dev>
References: <218812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218812/commits/13383f1e23d81111f4d17bde4337ac1e1cd763d0
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a new `nameArgument` argument to `submoduleWith` that allows
changing which argument the "name" (last item of `loc`, i.e. attribute
name or option name this submodule appears under) is bound to.

This avoids conflicts when `moduleType` is used inside a submodule,
where `name` would be set to both the outer submodule's name and the
inner one's. If the outer submodule type sets `nameArgument` to
something different, `moduleType` will continue using `name`, avoiding
the conflict.

Ideally, there should probably be a way to change the inner `name` too
to remove all ambiguity.
---
 lib/types.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 666e6502d161..6f56145677f8 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -696,6 +696,7 @@ rec {
       , specialArgs ? {}
       , shorthandOnlyDefinesConfig ? false
       , description ? null
+      , nameArgument ? "name"
       }@attrs:
       let
         inherit (lib.modules) evalModules;
@@ -724,7 +725,7 @@ rec {
             # &gt; and &lt; wouldn't be encoded correctly so the encoded values
             # would be used, and use of `<` and `>` would break the XML document.
             # It shouldn't cause an issue since this is cosmetic for the manual.
-            _module.args.name = lib.mkOptionDefault "‹name›";
+            _module.args.${nameArgument} = lib.mkOptionDefault "‹name›";
           }] ++ modules;
         };
 
@@ -741,7 +742,7 @@ rec {
         check = x: isAttrs x || isFunction x || path.check x;
         merge = loc: defs:
           (base.extendModules {
-            modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
+            modules = [ { _module.args.${nameArgument} = last loc; } ] ++ allModules defs;
             prefix = loc;
           }).config;
         emptyValue = { value = {}; };
