From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup script
Date: Thu, 29 Dec 2022 00:00:45 +0000
Message-ID: <208173.patch.bee8a0e62bf7@nixpkgs.nixlore.dev>
In-Reply-To: <208173@nixpkgs.nixlore.dev>
References: <208173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208173/commits/bee8a0e62bf7b70e7641f855419ac38b385e5d32
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 opts-tags.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/opts-tags.nix b/opts-tags.nix
index cb90db165eaf..889ffa367512 100644
--- a/opts-tags.nix
+++ b/opts-tags.nix
@@ -20,6 +20,9 @@ let
             type = lib.types.int;
           };
         };
+        config = {
+          nya.nya = 2;
+        };
       })
     ];
   };
@@ -30,7 +33,7 @@ let
     let line = if loc ? line then loc.line else 1;
     in
     if loc != null then
-    "${name}\t${loc.file}\t${toString line}\n"
+      "${name}\t${loc.file}\t${toString line}\n"
     else "";
 
   toTags = acc0: struct: (builtins.foldl'
@@ -39,11 +42,12 @@ let
       if item ? _type && item._type == "option" then
         acc ++ builtins.map (locationToTagLine (builtins.toString item)) item.declarationsWithLocations
       else toTags acc item
-    ) acc0
+    )
+    acc0
     (builtins.attrNames struct));
 in
 {
   inherit nixos lib testEm;
-  tags = builtins.concatStringsSep "" (builtins.sort builtins.lessThan (toTags [] nixos.options));
+  tags = set: builtins.concatStringsSep "" (builtins.sort builtins.lessThan (toTags [ ] set.options));
   dl = lib.optionAttrSetToDocList nixos.options;
 }
