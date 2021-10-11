From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/types: add attrsRec which is attrs but with recursiveUpdate
Date: Mon, 11 Oct 2021 16:51:07 +0000
Message-ID: <141274.patch.6e3f350bf032@nixpkgs.nixlore.dev>
In-Reply-To: <141274@nixpkgs.nixlore.dev>
References: <141274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141274/commits/6e3f350bf0320a1667ec2b09c13d661c871a5bf1
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This type fixes trouble that occurs when nested attrsets are used
---
 lib/types.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index c2532065d7ea..645c48e4cd6a 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -41,6 +41,7 @@ let
     mapAttrs
     optionalAttrs
     zipAttrsWith
+    recursiveUpdate
     ;
   inherit (lib.options)
     getFiles
@@ -344,6 +345,14 @@ rec {
       emptyValue = { value = {}; };
     };
 
+    attrsRec = mkOptionType {
+      name = "attrs";
+      description = "attribute set (merged recursively)";
+      check = isAttrs;
+      merge = loc: foldl' (res: def: recursiveUpdate res def.value) {};
+      emptyValue = { value = {}; };
+    };
+
     # derivation is a reserved keyword.
     package = mkOptionType {
       name = "package";
