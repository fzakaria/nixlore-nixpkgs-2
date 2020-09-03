From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] lib/modules: _module.check should always be internal
Date: Thu, 03 Sep 2020 14:21:24 +0000
Message-ID: <97023.patch.991dfccbd193@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023/commits/991dfccbd1935aabb76a20245ca0108aadd38f3c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly this option should probably just be removed
---
 lib/modules.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 2c827a01e01b..23dbe962491b 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -73,19 +73,20 @@ rec {
                   check ? true
                 }:
     let
-      # This internal module declare internal options under the `_module'
-      # attribute.  These options are fragile, as they are used by the
-      # module system to change the interpretation of modules.
+      # An internal module that's always added, defining special options which
+      # change the behavior of the module evaluation itself. This is under a
+      # `_`-prefixed namespace in order to prevent name clashes with
+      # user-defined options
       internalModule = rec {
         # FIXME: Using ./modules.nix directly breaks the doc for some reason
         _file = "lib/modules.nix";
 
         key = _file;
 
-        # These options are set to be internal only for prefix != [], aka it's
-        # a submodule evaluation. This way their docs are displayed only once
-        # as a top-level NixOS option, but will be hidden for all submodules,
-        # even though they are available there too
+        # Most of these options are set to be internal only for prefix != [],
+        # aka it's a submodule evaluation. This way their docs are displayed
+        # only once as a top-level NixOS option, but will be hidden for all
+        # submodules, even though they are available there too
         options = {
           _module.args = mkOption {
             # Because things like `mkIf` are entirely useless for
@@ -101,7 +102,7 @@ rec {
 
           _module.check = mkOption {
             type = types.bool;
-            internal = prefix != [];
+            internal = true;
             default = check;
             description = ''
               Whether to check whether all option definitions have matching
