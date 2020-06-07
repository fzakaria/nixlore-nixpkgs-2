From: "Nico Heitmann" <nico.heitmann01@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/krb5: output lists as multiple config entries
Date: Sun, 07 Jun 2020 15:51:59 +0000
Message-ID: <89748.patch.2b694b1e9f69@nixpkgs.nixlore.dev>
In-Reply-To: <89748@nixpkgs.nixlore.dev>
References: <89748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89748/commits/2b694b1e9f69ba8053bb7006337b051154c44e86
X-GitHub-Login: heinic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #89626
---
 nixos/modules/config/krb5/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/krb5/default.nix b/nixos/modules/config/krb5/default.nix
index 85ecb8633a34..58477fafc2d7 100644
--- a/nixos/modules/config/krb5/default.nix
+++ b/nixos/modules/config/krb5/default.nix
@@ -43,14 +43,15 @@ let
 
   indent = "  ";
 
-  mkRelation = name: value: "${name} = ${mkVal value}";
+  mkRelation = name: value:
+    if (isList value) then
+      concatMapStringsSep "\n" (mkRelation name) value
+    else "${name} = ${mkVal value}";
 
   mkVal = value:
     if (value == true) then "true"
     else if (value == false) then "false"
     else if (isInt value) then (toString value)
-    else if (isList value) then
-      concatMapStringsSep " " mkVal value
     else if (isAttrs value) then
       let configLines = concatLists
         (map (splitString "\n")
