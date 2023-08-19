From: "Tobias Widmann" <widmannt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/htop: fix boolean values in settings option
Date: Sat, 19 Aug 2023 18:34:41 +0000
Message-ID: <250231.patch.1776cbebe8ad@nixpkgs.nixlore.dev>
In-Reply-To: <250231@nixpkgs.nixlore.dev>
References: <250231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250231/commits/1776cbebe8addb0c41ea359e700b9023ca050c03
X-GitHub-Login: widmannt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When generating htoprc, in order to be recognized by htop, a boolean value
of 'false' should be written as '0', not an empty string.
---
 nixos/modules/programs/htop.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/htop.nix b/nixos/modules/programs/htop.nix
index 2682ced490ca..777ea709836e 100644
--- a/nixos/modules/programs/htop.nix
+++ b/nixos/modules/programs/htop.nix
@@ -9,7 +9,8 @@ let
   fmt = value:
     if isList value then concatStringsSep " " (map fmt value) else
     if isString value then value else
-    if isBool value || isInt value then toString value else
+    if isBool value then if value then "1" else "0" else
+    if isInt value then toString value else
     throw "Unrecognized type ${typeOf value} in htop settings";
 
 in
