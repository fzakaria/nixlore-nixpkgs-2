From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] lib.lists.unique: Switch from recursive function to using a fold
Date: Fri, 18 Dec 2020 22:29:59 +0000
Message-ID: <107176.patch.be88ad48c0a2@nixpkgs.nixlore.dev>
In-Reply-To: <107176@nixpkgs.nixlore.dev>
References: <107176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107176/commits/be88ad48c0a29c06ff5a97c3ffc04d70be18b670
X-GitHub-Login: vq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This improves performance by ~30-40% for smaller test cases and makes
larger cases where my laptop would OOM pass in seconds.

(cherry picked from commit 85605c8a296bd54e9c12e1bd1c33bf1e100d40b7)
---
 lib/lists.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index f424946c72cd..662140461f60 100644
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
 
