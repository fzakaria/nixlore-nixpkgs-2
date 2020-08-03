From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] nixos/openldap: Fix indentation
Date: Mon, 03 Aug 2020 14:28:39 +0000
Message-ID: <94610.patch.b2ebffe18634@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610/commits/b2ebffe18634e5038fe911b3bd2c74d26e7a7ab9
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/openldap.nix | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index fb043df9d60f..6f1ac3ed7172 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -51,26 +51,26 @@ let
           default = {};
           description = "Child entries of the current entry, with recursively the same structure.";
           example = lib.literalExample ''
-          {
-            "cn=schema" = {
-              # The attribute used in the DN must be defined
-              attrs = { cn = "schema"; };
-              children = {
-                # This entry's DN is expanded to "cn=foo,cn=schema"
-                "cn=foo" = { ... };
-              };
-              # These includes are inserted after "cn=schema", but before "cn=foo,cn=schema"
-              includes = [ ... ];
-            };
-          }
-        '';
+            {
+                "cn=schema" = {
+                # The attribute used in the DN must be defined
+                attrs = { cn = "schema"; };
+                children = {
+                    # This entry's DN is expanded to "cn=foo,cn=schema"
+                    "cn=foo" = { ... };
+                };
+                # These includes are inserted after "cn=schema", but before "cn=foo,cn=schema"
+                includes = [ ... ];
+                };
+            }
+          '';
         };
         includes = mkOption {
           type = types.listOf types.path;
           default = [];
           description = ''
-          LDIF files to include after the parent's attributes but before its children.
-        '';
+            LDIF files to include after the parent's attributes but before its children.
+          '';
         };
       };
     in types.submodule { inherit options; };
