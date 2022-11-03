From: "Jan Winkelmann (keks)" <git@keks.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Rework submodule documentation and explain list values.
Date: Thu, 03 Nov 2022 01:24:50 +0000
Message-ID: <199281.patch.11f728668f5a@nixpkgs.nixlore.dev>
In-Reply-To: <199281@nixpkgs.nixlore.dev>
References: <199281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199281/commits/11f728668f5adb1968fc9509b5ef133a810387e1
X-GitHub-Login: keks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://discourse.nixos.org/t/submodule-with-list-argument/22956 for
more information.

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 .../manual/development/option-types.section.md  | 13 ++++++++-----
 .../development/option-types.section.xml        | 17 +++++++++--------
 2 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 40b4d78b250e..ce09ed5e76df 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -197,13 +197,16 @@ merging is handled.
 
 Submodules are detailed in [Submodule](#section-option-types-submodule).
 
-`types.submodule` *`o`*
+`types.submodule` *`module`*
 
-:   A set of sub options *`o`*. *`o`* can be an attribute set, a function
-    returning an attribute set, or a path to a file containing such a
-    value. Submodules are used in composed types to create modular
-    options. This is equivalent to
+:   A nested module evaluation, containing its own set of options.
+    `module` can either be a single module (in the form of an attribute
+    set, a function, or a path), or as a list of modules (which then
+    gets processed just like a list assigned to `imports`). This type is
+    equivalent to
     `types.submoduleWith { modules = toList o; shorthandOnlyDefinesConfig = true; }`.
+    Submodules can be used in composed types to create multiple
+    occurrences of the submodule. 
 
 `types.submoduleWith` { *`modules`*, *`specialArgs`* ? {}, *`shorthandOnlyDefinesConfig`* ? false }
 
diff --git a/nixos/doc/manual/from_md/development/option-types.section.xml b/nixos/doc/manual/from_md/development/option-types.section.xml
index 4036bc0ba743..c1bcb77ba7e3 100644
--- a/nixos/doc/manual/from_md/development/option-types.section.xml
+++ b/nixos/doc/manual/from_md/development/option-types.section.xml
@@ -402,18 +402,19 @@
       <varlistentry>
         <term>
           <literal>types.submodule</literal>
-          <emphasis><literal>o</literal></emphasis>
+          <emphasis><literal>module</literal></emphasis>
         </term>
         <listitem>
           <para>
-            A set of sub options
-            <emphasis><literal>o</literal></emphasis>.
-            <emphasis><literal>o</literal></emphasis> can be an
-            attribute set, a function returning an attribute set, or a
-            path to a file containing such a value. Submodules are used
-            in composed types to create modular options. This is
-            equivalent to
+            A nested module evaluation, containing its own set of
+            options. <literal>module</literal> can either be a single
+            module (in the form of an attribute set, a function, or a
+            path), or as a list of modules (which then gets processed
+            just like a list assigned to <literal>imports</literal>).
+            This type is equivalent to
             <literal>types.submoduleWith { modules = toList o; shorthandOnlyDefinesConfig = true; }</literal>.
+            Submodules can be used in composed types to create multiple
+            occurrences of the submodule.
           </para>
         </listitem>
       </varlistentry>
