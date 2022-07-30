From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Sat, 30 Jul 2022 04:15:39 +0000
Message-ID: <167388.rc933731656@nixpkgs.nixlore.dev>
In-Reply-To: <167388.rc933727593@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.rc933727593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933731656
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -334,6 +334,78 @@ rec {
>  ${expr "" v}
>  </plist>'';
> 
> +  toLibconfig = { }:

```git
diff --git a/lib/generators.nix b/lib/generators.nix
index 0eab0c076c1..23f57e5fdcd 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -393,6 +393,39 @@ ${expr "" v}
     v:
     let
       isFloat = builtins.isFloat or (x: false);
+      isHexString = str: builtins.match "^[+-]?0x[0-9a-fA-F]+$" str != null;
+      isOctalString = str: builtins.match "^[+-]?0[1-7][0-7]*$" str != null;
+      isLongString = str: builtins.match "^[+-]?[0-9]+L$" str != null;
+      isNumber = x: (isHexString x) || (isOctalString x) || (isLongString x);
+      isScalar = builtins.isString or isNumber or builtins.isFloat or builtins.isBool;
+
+      isArray = x: let
+        typed = builtins.groupBy type x;
+      in
+        !(typed ? "null") && !(typed ? "complex");
+
+      type = x:
+        with builtins;
+        if x == null then
+          "null"
+        else if isBool x then
+          "bool"
+        else if isInt x then
+          "int"
+        else if isFloat x then
+          "float"
+        else if isString x then
+          if isHexString x then
+            "hex"
+          else if isOctalString x then
+            "octal"
+          else if isLongString x then
+            "long"
+          else
+            "string"
+        else
+          "complex";
+
       expr = ind: x:
         with builtins;
         if x == null then
@@ -404,7 +437,10 @@ ${expr "" v}
         else if isFloat x then
           num ind x
         else if isString x then
-          str ind x
+          if isNumber x then
+            lit ind x
+          else
+            str ind x
         else if isPath x then
           path ind x
         else if isList x then
@@ -421,6 +457,7 @@ ${expr "" v}
       str = ind: x: literal ind ''"${x}"'';
       key = ind: x: literal ind "${x}: ";
       path = ind: x: literal ind (toString x);
+      lit = ind: x: literal ind "${x}";
 
       indent = ind: expr "\t${ind}";
 
@@ -430,11 +467,18 @@ ${expr "" v}
         '' (indent ind);
 
       list = ind: x:
-        libStr.concatStringsSep "\n" [
-          (literal ind "(")
-          (item ind x)
-          (literal ind ")")
-        ];
+        if isArray x then
+          libStr.concatStringsSep "\n" [
+            (literal ind "[")
+            (item ind x)
+            (literal ind "]")
+          ]
+        else
+          libStr.concatStringsSep "\n" [
+            (literal ind "(")
+            (item ind x)
+            (literal ind ")")
+          ];
 
       attrs = ind: x:
         libStr.concatStringsSep "\n" [
```

Here's a vaguely correct patch to allow the example to generate valid config. [Integers](https://hyperrealm.github.io/libconfig/libconfig_manual.html#Integer-Values), and [Longs](https://hyperrealm.github.io/libconfig/libconfig_manual.html#g_t64_002dbit-Integer-Values) need you to squint at strings to see if they are really number literals. (regex... uh... works). [Arrays](https://hyperrealm.github.io/libconfig/libconfig_manual.html#Arrays) are just ambiguous in nix config. The above "works". It's complex enough to need tests. I'd be worried `(...)` where all elements had the same type is expected somewhere and the above would spit out `[...]` instead breaking some tool. Explaining some conventional naming strategy  (`"key.array" = [...]`) would work but be confusing to debug.

This seems like a place nix the language isn't suitable on it's own. Alternatives?
