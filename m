From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.lists.unique: Switch from recursive function to using a fold
Date: Tue, 24 Nov 2020 05:24:58 +0000
Message-ID: <104744.patch.85605c8a296b@nixpkgs.nixlore.dev>
In-Reply-To: <104744@nixpkgs.nixlore.dev>
References: <104744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104744/commits/85605c8a296bd54e9c12e1bd1c33bf1e100d40b7
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This improves performance by ~30-40% for smaller test cases and makes
larger cases where my laptop would OOM pass in seconds.
---
 lib/lists.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 6c97e0686aa8..06cee2eb112a 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -640,13 +640,7 @@ rec {
        unique [ 3 2 3 4 ]
        => [ 3 2 4 ]
    */
-  unique = list:
-    if list == [] then
-      []
-    else
-      let
-        x = head list;
-      in [x] ++ unique (remove x list);
+ unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
 
   /* Intersects list 'e' and another list. O(nm) complexity.
 
