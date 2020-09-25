From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Add some quotes for improved github nix rendering
Date: Fri, 25 Sep 2020 14:31:52 +0000
Message-ID: <98761.patch.a66523728a8d@nixpkgs.nixlore.dev>
In-Reply-To: <98761@nixpkgs.nixlore.dev>
References: <98761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98761/commits/a66523728a8da1e87c71adca90e900ec15992bd0
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index a00ac58d9367..5d507ea300bf 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -172,9 +172,9 @@ rec {
           if isAttrs value then
             lib.mapAttrsToList (name: value: recurse ([ name ] ++ path) value) value
           else if length path > 1 then {
-            ${concatStringsSep "." (lib.reverseList (tail path))}.${head path} = value;
+            "${concatStringsSep "." (lib.reverseList (tail path))}.${head path}" = value;
           } else {
-            ${head path} = value;
+            "${head path}" = value;
           };
       in attrs: lib.foldl lib.recursiveUpdate { } (lib.flatten (recurse [ ] attrs));
 
