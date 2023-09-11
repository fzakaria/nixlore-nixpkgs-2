From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 11 Sep 2023 22:49:42 +0000
Message-ID: <234615.c1714686973@nixpkgs.nixlore.dev>
In-Reply-To: <234615@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#issuecomment-1714686973
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the tests do not actually run.

Also, I am thinking of getting rid of `mkEmptyArray` since it needs to be replaced `mkArray` when one decides to to add elements. Something like the following.


```patch
diff --git a/lib/gvariant.nix b/lib/gvariant.nix
index 3142ffc5f149..06bd3ef6a297 100644
--- a/lib/gvariant.nix
+++ b/lib/gvariant.nix
@@ -66,7 +66,11 @@ rec {
     else if builtins.isString v then
       mkString v
     else if builtins.isList v then
-      mkArray v
+      let
+        vs = map mkValue v;
+        head = lib.throwIf (v == [ ]) "Attempting to create an empty array but mkValue does not allow specifying type. Please create empty array with mkArray and pass the type explicitly." (builtins.head vs);
+      in
+      mkArray head.type vs
     else if isGVariant v then
       v
     else
@@ -75,15 +79,15 @@ rec {
   /* Returns the GVariant array from the given type of the elements and a Nix list.
 
      Type:
-       mkArray :: [Any] -> gvariant
+       mkArray :: gvariant.type -> [Any] -> gvariant
 
      Example:
        # Creating a string array
-       lib.gvariant.mkArray [ "a" "b" "c" ]
+       lib.gvariant.mkArray  [ "a" "b" "c" ]
   */
-  mkArray = elems:
+  mkArray = elemType: elems:
     let
-      vs = map mkValue (lib.throwIf (elems == [ ]) "Please create empty array with mkEmptyArray." elems);
+      vs = map mkValue elems;
       elemType = lib.throwIfNot (lib.all (t: (head vs).type == t) (map (v: v.type) vs))
         "Elements in a list should have same type."
         (head vs).type;
@@ -93,19 +97,6 @@ rec {
         "@${self.type} [${concatMapStringsSep "," toString self.value}]";
     };
 
-  /* Returns the GVariant array from the given empty Nix list.
-
-     Type:
-       mkEmptyArray :: gvariant.type -> gvariant
-
-     Example:
-       # Creating an empty string array
-       lib.gvariant.mkEmptyArray (lib.gvariant.type.string)
-  */
-  mkEmptyArray = elemType: mkPrimitive (type.arrayOf elemType) [ ] // {
-    __toString = self: "@${self.type} []";
-  };
-
 
   /* Returns the GVariant variant from the given Nix value. Variants are containers
      of different GVariant type.
diff --git a/lib/tests/modules/gvariant.nix b/lib/tests/modules/gvariant.nix
index a792ebf85b74..d2bbbbcc88b2 100644
--- a/lib/tests/modules/gvariant.nix
+++ b/lib/tests/modules/gvariant.nix
@@ -31,12 +31,12 @@ in {
         { uint64 = mkUint64 42; }
 
         { array1 = [ "one" ]; }
-        { array1 = mkArray [ "two" ]; }
-        { array2 = mkArray [ (mkInt32 1) ]; }
-        { array2 = mkArray [ (nkUint32 2) ]; }
+        { array1 = mkArray type.string [ "two" ]; }
+        { array2 = mkArray type.int32 [ (mkInt32 1) ]; }
+        { array2 = mkArray type.uint32 [ (nkUint32 2) ]; }
 
         { emptyArray1 = [ ]; }
-        { emptyArray2 = mkEmptyArray type.uint32; }
+        { emptyArray2 = mkArray type.uint32 []; }
 
         { string = "foo"; }
         { string = "foo"; }
```
