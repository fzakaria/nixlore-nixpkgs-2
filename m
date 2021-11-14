From: "hyperfekt" <git@hyperfekt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/attrsets: add mapAttrByPath function
Date: Sun, 14 Nov 2021 16:08:48 +0000
Message-ID: <145952.patch.491bcd33387a@nixpkgs.nixlore.dev>
In-Reply-To: <145952@nixpkgs.nixlore.dev>
References: <145952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145952/commits/491bcd33387ad6a65e7aaa1ad82e1fda7c7f8dbf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/library/attrsets.xml | 64 +++++++++++++++++++++++++++++-
 lib/attrsets.nix                   | 26 +++++++++++-
 lib/default.nix                    |  4 +-
 3 files changed, 90 insertions(+), 4 deletions(-)

diff --git a/doc/functions/library/attrsets.xml b/doc/functions/library/attrsets.xml
index 9d36becd496c..ba9cdf97c480 100644
--- a/doc/functions/library/attrsets.xml
+++ b/doc/functions/library/attrsets.xml
@@ -204,7 +204,69 @@ lib.attrsets.getAttrFromPath [ "a" "b" ] { a = { b = 3; }; }
    <title>Throwing after failing to get a value from an attribute set</title>
 <programlisting><![CDATA[
 lib.attrsets.getAttrFromPath [ "x" "y" ] { }
-=> error: cannot find attribute `x.y'
+=> error: cannot find attribute `x.y`
+]]></programlisting>
+  </example>
+ </section>
+
+ <section xml:id="function-library-lib.attrsets.mapAttrByPath">
+  <title><function>lib.attrsets.mapAttrByPath</function></title>
+
+  <subtitle><literal>mapAttrByPath :: [String] -> AttrSet -> (Value -> Value) -> AttrSet</literal>
+  </subtitle>
+
+  <xi:include href="./locations.xml" xpointer="lib.attrsets.mapAttrByPath" />
+
+  <para>
+   Apply a <varname>function</varname> to the attribute in the passed attribute <varname>set</varname> at the path <varname>attrPath</varname>. Will throw if the original attribute set does not have a value with that path.
+  </para>
+
+  <variablelist>
+   <varlistentry>
+    <term>
+     <varname>attrPath</varname>
+    </term>
+    <listitem>
+     <para>
+      A list of strings representing the path through the nested attribute set <varname>set</varname>.
+     </para>
+    </listitem>
+   </varlistentry>
+   <varlistentry>
+    <term>
+     <varname>set</varname>
+    </term>
+    <listitem>
+     <para>
+      The nested attribute set to find the value in.
+     </para>
+    </listitem>
+   </varlistentry>
+   <varlistentry>
+    <term>
+     <varname>function</varname>
+    </term>
+    <listitem>
+     <para>
+      The function to apply to that value.
+     </para>
+    </listitem>
+   </varlistentry>
+  </variablelist>
+
+  <example xml:id="function-library-lib.attrsets.mapAttrByPath-example-success">
+   <title>Succesfully applying a function to an attribute</title>
+<programlisting><![CDATA[
+mapAttrByPath ["a"] { a = { b = 5; }; } (x: { c = x.b - 2; })
+=> {a = { c = 3; }; }
+]]></programlisting>
+  </example>
+
+  <example xml:id="function-library-lib.attrsets.mapAttrByPath-example-throw">
+   <title>Throwing after failing to get a value from an attribute set</title>
+<programlisting><![CDATA[
+lib.attrsets.mapAttrByPath [ "x" "y" ] { }
+=> error: cannot find attribute `x.y`
 ]]></programlisting>
   </example>
  </section>
diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 812521ce6d1c..4d92f3c5ff3d 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -74,10 +74,34 @@ rec {
        => error: cannot find attribute `z.z'
   */
   getAttrFromPath = attrPath: set:
-    let errorMsg = "cannot find attribute `" + concatStringsSep "." attrPath + "'";
+    let errorMsg = "cannot find attribute `${concatStringsSep "." attrPath}`";
     in attrByPath attrPath (abort errorMsg) set;
 
 
+  /* Apply a function to an attribute in a nested attribute set. If it doesn't
+     find the path it will throw.
+
+     Example:
+       mapAttrByPath ["a"] { a = { b = 5; }; } (x: { c = x.b - 2; })
+       => {a = { c = 3; }; }
+  */
+  mapAttrByPath = attrPath: set: f:
+    let
+      errorMsg = "cannot find attribute `${concatStringsSep "." attrPath}`";
+      recur = attrPath: set:
+        if attrPath == [] then
+          f set
+        else
+          if set ? ${head attrPath} then
+            set // {
+              ${head attrPath} = recur (tail attrPath) set.${head attrPath};
+            }
+          else
+            abort errorMsg;
+    in
+      recur attrPath set;
+
+
   /* Return the specified attributes from a set.
 
      Example:
diff --git a/lib/default.nix b/lib/default.nix
index 5a85c5421172..c879547cf0f2 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -72,8 +72,8 @@ let
     inherit (self.fixedPoints) fix fix' converge extends composeExtensions
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
-      getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
-      filterAttrsRecursive foldAttrs collect nameValuePair mapAttrs
+      getAttrFromPath mapAttrByPath attrVals attrValues getAttrs catAttrs
+      filterAttrs filterAttrsRecursive foldAttrs collect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList mapAttrsRecursive mapAttrsRecursiveCond
       genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
