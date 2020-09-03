From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] nixos/modules: Expose the internal module in the top-level documentation
Date: Thu, 03 Sep 2020 14:21:18 +0000
Message-ID: <97023.patch.3759a77fcda2@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023/commits/3759a77fcda2e33f89023b8c6b1476e8fa413a8e
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix    | 15 ++++++++++-----
 lib/tests/misc.nix |  2 +-
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 9ff8f4701bb3..e3f7ca3581ca 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -77,10 +77,15 @@ rec {
       # attribute.  These options are fragile, as they are used by the
       # module system to change the interpretation of modules.
       internalModule = rec {
-        _file = ./modules.nix;
+        # FIXME: Using ./modules.nix directly breaks the doc for some reason
+        _file = "lib/modules.nix";
 
         key = _file;
 
+        # These options are set to be internal only for prefix != [], aka it's
+        # a submodule evaluation. This way their docs are displayed only once
+        # as a top-level NixOS option, but will be hidden for all submodules,
+        # even though they are available there too
         options = {
           _module.args = mkOption {
             # Because things like `mkIf` are entirely useless for
@@ -90,13 +95,13 @@ rec {
             # a `_module.args.pkgs = import (fetchTarball { ... }) {}` won't
             # start a download when `pkgs` wasn't evaluated.
             type = types.lazyAttrsOf types.unspecified;
-            internal = true;
+            internal = prefix != [];
             description = "Arguments passed to each module.";
           };
 
           _module.check = mkOption {
             type = types.bool;
-            internal = true;
+            internal = prefix != [];
             default = check;
             description = "Whether to check whether all option definitions have matching declarations.";
           };
@@ -104,7 +109,7 @@ rec {
           _module.freeformType = mkOption {
             # Disallow merging for now, but could be implemented nicely with a `types.optionType`
             type = types.nullOr (types.uniq types.attrs);
-            internal = true;
+            internal = prefix != [];
             default = null;
             description = ''
               If set, merge all definitions that don't have an associated option
@@ -141,7 +146,7 @@ rec {
               }
             '';
             default = {};
-            internal = true;
+            internal = prefix != [];
             type = types.attrsOf (types.submodule {
               # TODO: Rename to assertion? Or allow also setting assertion?
               options.enable = mkOption {
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 35a5801c724f..2d53ed81176d 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -655,7 +655,7 @@ runTests {
           modules = [ module ];
         }).options;
 
-        locs = filter (o: ! o.internal) (optionAttrSetToDocList options);
+        locs = filter (o: ! o.internal) (optionAttrSetToDocList (removeAttrs options [ "_module" ]));
       in map (o: o.loc) locs;
     expected = [ [ "foo" ] [ "foo" "<name>" "bar" ] [ "foo" "bar" ] ];
   };
