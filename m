From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib/modules.nix: Clean up mergeAttrDefinitionsWithPrio impl
Date: Fri, 16 Jun 2023 20:13:27 +0000
Message-ID: <238136.patch.895ac1763416@nixpkgs.nixlore.dev>
In-Reply-To: <238136@nixpkgs.nixlore.dev>
References: <238136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238136/commits/895ac176341606688b864bc84312140c065db741
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index c7dcccd7a1dc..381675f611df 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -920,14 +920,7 @@ let
       option -> attrsOf { highestPrio, value }
   */
   mergeAttrDefinitionsWithPrio = opt:
-        let subAttrDefs =
-              lib.concatMap
-                ({ value, ... }@def:
-                  map
-                    (value: def // { inherit value; })
-                    (lib.pushDownProperties value)
-                )
-                opt.definitionsWithLocations;
+        let
             defsByAttr =
               lib.zipAttrs (
                 lib.concatLists (
@@ -935,7 +928,7 @@ let
                     ({ value, ... }@def:
                       map
                         (lib.mapAttrsToList (k: value: { ${k} = def // { inherit value; }; }))
-                        (lib.pushDownProperties value)
+                        (pushDownProperties value)
                     )
                     opt.definitionsWithLocations
                 )
