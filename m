From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib/types: add `recursive`
Date: Thu, 29 Dec 2022 12:44:56 +0000
Message-ID: <208227.patch.70eef598f7d4@nixpkgs.nixlore.dev>
In-Reply-To: <208227@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227/commits/70eef598f7d4c8894162384f5b5934f40eaaeeca
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A recursively defined type that doesn't trigger infinite recursions when
evaluating `description` and `getSubOptions`.
---
 lib/types.nix                                 | 10 ++++++++
 .../development/option-types.section.md       | 10 ++++++++
 .../development/option-types.section.xml      | 23 +++++++++++++++++++
 3 files changed, 43 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 666e6502d161..8ba944d03ef6 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -886,6 +886,16 @@ rec {
     # Augment the given type with an additional type check function.
     addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
 
+    # A recursively defined type that doesn't trigger infinite recursions.
+    recursive = tf: let
+      base = tf (mkOptionType { name = "itself"; description = "itself"; descriptionClass = "noun"; });
+      type = tf type // {
+        description = "recursive type of ${optionDescriptionPhrase (class: class == "noun" || class == "composite") base}";
+        descriptionClass = "composite";
+        inherit (base) getSubOptions getSubModules substSubModules;
+      };
+    in type;
+
   };
 };
 
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 0e9c4a4d16be..0f2decf0b8f9 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -337,6 +337,16 @@ Composed types are types that take a type as parameter. `listOf
     value of type *`to`*. Can be used to preserve backwards compatibility
     of an option if its type was changed.
 
+`types.recursive` *`f`*
+
+:   A recursively defined type based on the fixed point of `f`.
+    As an example, you could define the type of boolean [rose trees](https://en.wikipedia.org/wiki/Rose_tree)
+    as `with types; recursive (t: either bool (listOf t))`. If you used
+    `lib.fix` instead of `recursive`, you would run into infinite recursions
+    as the module system tries to determine the description and suboptions of this type.
+
+    This is useful for defining recursive formats such as JSON.
+
 ## Submodule {#section-option-types-submodule}
 
 `submodule` is a very powerful type that defines a set of sub-options
diff --git a/nixos/doc/manual/from_md/development/option-types.section.xml b/nixos/doc/manual/from_md/development/option-types.section.xml
index 363399b08661..ad05a99de5df 100644
--- a/nixos/doc/manual/from_md/development/option-types.section.xml
+++ b/nixos/doc/manual/from_md/development/option-types.section.xml
@@ -698,6 +698,29 @@
           </para>
         </listitem>
       </varlistentry>
+      <varlistentry>
+        <term>
+          <literal>types.recursive</literal>
+          <emphasis><literal>f</literal></emphasis>
+        </term>
+        <listitem>
+          <para>
+            A recursively defined type based on the fixed point of
+            <literal>f</literal>. As an example, you could define the
+            type of boolean
+            <link xlink:href="https://en.wikipedia.org/wiki/Rose_tree">rose
+            trees</link> as
+            <literal>with types; recursive (t: either bool (listOf t))</literal>.
+            If you used <literal>lib.fix</literal> instead of
+            <literal>recursive</literal>, you would run into infinite
+            recursions as the module system tries to determine the
+            description and suboptions of this type.
+          </para>
+          <para>
+            This is useful for defining recursive formats such as JSON.
+          </para>
+        </listitem>
+      </varlistentry>
     </variablelist>
   </section>
   <section xml:id="section-option-types-submodule">
