From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib/types: Fix emptyValue of listOf and nonEmptyListOf
Date: Mon, 02 Aug 2021 20:15:11 +0000
Message-ID: <132448.patch.063540e83fef@nixpkgs.nixlore.dev>
In-Reply-To: <132448@nixpkgs.nixlore.dev>
References: <132448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132448/commits/063540e83fefe7a7880620bdef43a0ec736bb5ad
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An empty list is [], not {}!

Also, non-empty lists shouldn't have a default of an empty list!
---
 lib/types.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 244cbb6b5354..ef38d0d3a881 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -377,7 +377,7 @@ rec {
             ).optionalValue
           ) def.value
         ) defs)));
-      emptyValue = { value = {}; };
+      emptyValue = { value = []; };
       getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["*"]);
       getSubModules = elemType.getSubModules;
       substSubModules = m: listOf (elemType.substSubModules m);
@@ -389,7 +389,7 @@ rec {
       let list = addCheck (types.listOf elemType) (l: l != []);
       in list // {
         description = "non-empty " + list.description;
-        # Note: emptyValue is left as is, because another module may define an element.
+        emptyValue = { };
       };
 
     attrsOf = elemType: mkOptionType rec {
