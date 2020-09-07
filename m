From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc: Add docs for types.orderOf
Date: Mon, 07 Sep 2020 19:45:16 +0000
Message-ID: <97392.patch.a4d99a3943a1@nixpkgs.nixlore.dev>
In-Reply-To: <97392@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392/commits/a4d99a3943a1450a35c33e0493c4ba8cf415586a
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/option-types.xml | 100 ++++++++++++++++++
 1 file changed, 100 insertions(+)

diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
index 5a6dae6e9912..2d4bf3b5d049 100644
--- a/nixos/doc/manual/development/option-types.xml
+++ b/nixos/doc/manual/development/option-types.xml
@@ -360,6 +360,106 @@
      </para>
     </listitem>
    </varlistentry>
+   <varlistentry>
+    <term>
+     <varname>types.orderOf</varname> {
+      <replaceable>before</replaceable> ? a: b: false,
+      <replaceable>elemType</replaceable> }
+    </term>
+    <listitem>
+     <para>
+      A set of elements of type <replaceable>elemType</replaceable>, ordered
+      according to the given partial ordering function <replaceable>before
+      </replaceable>, equivalent to a
+      <link xlink:href="https://en.wikipedia.org/wiki/Directed_acyclic_graph">
+      DAG (directed acyclic graph)</link>. This type takes an attribute set
+      with the following attributes as a parameter:
+      <itemizedlist>
+       <listitem><para>
+        <replaceable>elemType</replaceable>
+        The type of elements. The <literal>orderOf</literal> type accepts
+        the same values as <literal>attrsOf elemType</literal> accepts.
+       </para></listitem>
+       <listitem><para> <replaceable>before</replaceable>
+        The partial ordering function. It takes two parameters, each an
+        attribute set of the form
+        <variablelist>
+         <varlistentry>
+          <term><varname>name</varname></term>
+          <listitem>
+           <para>
+            The attribute name of the entry.
+           </para>
+          </listitem>
+         </varlistentry>
+         <varlistentry>
+          <term><varname>value</varname></term>
+          <listitem>
+           <para>
+            The attribute value of the entry. This is of type <replaceable>elemType</replaceable>.
+           </para>
+          </listitem>
+         </varlistentry>
+        </variablelist>
+        This function should return <literal>true</literal> if the first parameter should be ordered <emphasis>before</emphasis> the second one.
+       </para></listitem>
+      </itemizedlist>
+      The result of this type is a list of <replaceable>elemType</replaceable>
+      items, ordered according to the <replaceable>before</replaceable> function.
+      If there are multiple possible orderings an arbitrary one of them is chosen.
+     </para>
+     <example xml:id="ex-orderOf"><title><literal>orderOf</literal> Example</title><para>
+      Here is a simple example of using this type to order a list of text
+      entries by allowing them to specify which entries they should come
+      before of.
+<programlisting>
+{ lib, ... }:
+{
+  options.value = lib.mkOption {
+    type = lib.types.orderOf {
+      # a should come before b if the value of a specifies { before.&lt;b&gt; = true; }
+      before = a: b: a.value.before.${b.name} or false;
+      elemType = lib.types.submodule {
+        options.text = lib.mkOption {
+          type = lib.types.str;
+        };
+        options.before = lib.mkOption {
+          type = lib.types.attrsOf lib.types.bool;
+          default = {};
+        };
+      };
+    };
+  };
+
+  config.value = {
+    foo = {
+      text = "This is foo";
+      before.bar = true;
+    };
+    bar = {
+      text = "This is bar";
+    };
+  };
+}
+</programlisting>
+      This option will evaluate to
+<programlisting>
+[
+  {
+    text = "This is foo";
+    before = {
+      bar = true;
+    };
+  }
+  {
+    text = "This is bar";
+    before = { };
+  }
+]
+</programlisting>
+     </para></example>
+    </listitem>
+   </varlistentry>
    <varlistentry>
     <term>
      <varname>types.lazyAttrsOf</varname> <replaceable>t</replaceable>
