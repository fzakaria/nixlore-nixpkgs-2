From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add new assert function: assertSubListOf
Date: Thu, 06 Jan 2022 15:31:33 +0000
Message-ID: <153740.patch.88abf9577cee@nixpkgs.nixlore.dev>
In-Reply-To: <153740@nixpkgs.nixlore.dev>
References: <153740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153740/commits/88abf9577cee037fb7930a466191e005b2bc195f
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/library/asserts.xml | 57 +++++++++++++++++++++++++++++++
 lib/asserts.nix                   | 21 ++++++++++++
 lib/default.nix                   |  2 +-
 3 files changed, 79 insertions(+), 1 deletion(-)

diff --git a/doc/functions/library/asserts.xml b/doc/functions/library/asserts.xml
index 7c94222ef139..865b5f201b17 100644
--- a/doc/functions/library/asserts.xml
+++ b/doc/functions/library/asserts.xml
@@ -109,4 +109,61 @@ stderr> trace: sslLibrary must be one of "openssl", "libressl", but is: "bearssl
         ]]></programlisting>
   </example>
  </section>
+
+ <section xml:id="function-library-lib.asserts.assertSubListOf">
+  <title><function>lib.asserts.assertSubListOf</function></title>
+
+  <subtitle><literal>assertSubListOf :: String -> StringList ->
+      StringList -> Bool</literal>
+  </subtitle>
+
+  <xi:include href="./locations.xml" xpointer="lib.asserts.assertSubListOf" />
+
+  <para>
+   Specialized <function>asserts.assertMsg</function> for checking if <varname>val</varname> is a sublist of <varname>xs</varname>. Useful for checking enums.
+  </para>
+
+  <variablelist>
+   <varlistentry>
+    <term>
+     <varname>name</varname>
+    </term>
+    <listitem>
+     <para>
+      The name of the variable the user entered <varname>val</varname> into, for inclusion in the error message.
+     </para>
+    </listitem>
+   </varlistentry>
+   <varlistentry>
+    <term>
+     <varname>val</varname>
+    </term>
+    <listitem>
+     <para>
+      The value of what the user provided, to be compared against the values in <varname>xs</varname>.
+     </para>
+    </listitem>
+   </varlistentry>
+   <varlistentry>
+    <term>
+     <varname>xs</varname>
+    </term>
+    <listitem>
+     <para>
+      The list of valid values.
+     </para>
+    </listitem>
+   </varlistentry>
+  </variablelist>
+
+  <example xml:id="function-library-lib.asserts.assertSubListOf-example">
+   <title>Ensuring a user provided a valid value</title>
+<programlisting><![CDATA[
+let colorVariants = ["bright" "dark" "black"]
+in assertSubListOf "color variants" colorVariants [ "standard" "light" "dark" ];
+=> false
+stderr> trace: color variants must be a sublist of "standard", "light", "dark", but contains: "bright", "black"
+]]></programlisting>
+  </example>
+ </section>
 </section>
diff --git a/lib/asserts.nix b/lib/asserts.nix
index 8a5f1fb3feb7..1d14e7472667 100644
--- a/lib/asserts.nix
+++ b/lib/asserts.nix
@@ -41,4 +41,25 @@ rec {
       lib.generators.toPretty {} xs}, but is: ${
         lib.generators.toPretty {} val}";
 
+  /* Specialized `assertMsg` for checking if val is a sublist of a
+     list. Useful for checking enums.
+
+     Example:
+       let colorVariants = ["bright" "dark" "black"]
+       in assertSubListOf "color variants" colorVariants [ "standard" "light" "dark" ];
+       => false
+       stderr> trace: color variants must be a sublist of "standard", "light", "dark", but contains: "bright", "black"
+
+     Type:
+       assertOneOf :: String -> List ComparableVal -> List ComparableVal -> Bool
+  */
+  assertSubListOf = name: val: xs:
+    let
+      unexpected = lib.subtractLists xs val;
+    in
+      lib.assertMsg (unexpected == [])
+        "${name} must be a sublist of ${
+          lib.generators.toPretty {} xs}, but contains: ${
+            lib.generators.toPretty {} unexpected}";
+
 }
diff --git a/lib/default.nix b/lib/default.nix
index fe5d2db0db8f..816e81bf5068 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -129,7 +129,7 @@ let
     inherit (self.types) isType setType defaultTypeMerge defaultFunctor
       isOptionType mkOptionType;
     inherit (self.asserts)
-      assertMsg assertOneOf;
+      assertMsg assertOneOf assertSubListOf;
     inherit (self.debug) addErrorContextToAttrs traceIf traceVal traceValFn
       traceXMLVal traceXMLValMarked traceSeq traceSeqN traceValSeq
       traceValSeqFn traceValSeqN traceValSeqNFn traceFnSeqN traceShowVal
