From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: addCheckDesc: init
Date: Tue, 29 Mar 2022 23:22:28 +0000
Message-ID: <166336.patch.6dcd1fd850de@nixpkgs.nixlore.dev>
In-Reply-To: <166336@nixpkgs.nixlore.dev>
References: <166336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166336/commits/6dcd1fd850de17eca0a82b13230626b2f14ee8a9
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's used in only a couple places, but being able to communicate what
check was violated will help with cryptic error messages like:

    error: A definition for option `programs._1password-gui.gid' is not of type `signed integer'. Definition values:
           - In `/home/vin/workspace/vcs/nixpkgs/master/test.nix': 998

Instead, add the ability to append a nice description of the check:

    error: A definition for option `programs._1password-gui.gid' is not of type `signed integer (with check: greater than or equal to 1000)'. Definition values:
           - In `/home/vin/workspace/vcs/nixpkgs/master/test.nix': 998
---
 lib/types.nix                                              | 5 +++++
 nixos/doc/manual/development/option-types.section.md       | 4 ++--
 .../manual/from_md/development/option-types.section.xml    | 4 ++--
 nixos/modules/services/networking/multipath.nix            | 4 +---
 nixos/modules/tasks/filesystems.nix                        | 7 ++-----
 5 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 5c4b96310617..602b8c0570db 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -752,6 +752,11 @@ rec {
     # Augment the given type with an additional type check function.
     addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
 
+    # Augment the given type with an additional type check function and a
+    # description of what the check validates.
+    addCheckDesc = desc: elemType: check: types.addCheck elemType check
+      // { description = "${elemType.description} (with check: ${desc})"; };
+
   };
 };
 
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 00f1d85bdb61..a19b5b2dd766 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -436,7 +436,7 @@ Types are mainly characterized by their `check` and `merge` functions.
 
 :   The function to type check the value. Takes a value as parameter and
     return a boolean. It is possible to extend a type check with the
-    `addCheck` function ([Example: Adding a type check](#ex-extending-type-check-1)),
+    `addCheckDesc` function ([Example: Adding a type check](#ex-extending-type-check-1)),
     or to fully override the check function
     ([Example: Overriding a type check](#ex-extending-type-check-2)).
 
@@ -447,7 +447,7 @@ Types are mainly characterized by their `check` and `merge` functions.
     ```nix
     byte = mkOption {
       description = "An integer between 0 and 255.";
-      type = types.addCheck types.int (x: x >= 0 && x <= 255);
+      type = types.addCheckDesc "between 0 and 255" types.int (x: x >= 0 && x <= 255);
     };
     ```
     :::
diff --git a/nixos/doc/manual/from_md/development/option-types.section.xml b/nixos/doc/manual/from_md/development/option-types.section.xml
index 444729292702..7dfa085decc4 100644
--- a/nixos/doc/manual/from_md/development/option-types.section.xml
+++ b/nixos/doc/manual/from_md/development/option-types.section.xml
@@ -757,7 +757,7 @@ config.mod.two = { foo = 2; bar = &quot;two&quot;; };
           <para>
             The function to type check the value. Takes a value as
             parameter and return a boolean. It is possible to extend a
-            type check with the <literal>addCheck</literal> function
+            type check with the <literal>addCheckDesc</literal> function
             (<link linkend="ex-extending-type-check-1">Example: Adding a
             type check</link>), or to fully override the check function
             (<link linkend="ex-extending-type-check-2">Example:
@@ -771,7 +771,7 @@ config.mod.two = { foo = 2; bar = &quot;two&quot;; };
           <programlisting language="bash">
 byte = mkOption {
   description = &quot;An integer between 0 and 255.&quot;;
-  type = types.addCheck types.int (x: x &gt;= 0 &amp;&amp; x &lt;= 255);
+  type = types.addCheckDesc &quot;between 0 and 255&quot; types.int (x: x &gt;= 0 &amp;&amp; x &lt;= 255);
 };
 </programlisting>
           <anchor xml:id="ex-extending-type-check-2" />
diff --git a/nixos/modules/services/networking/multipath.nix b/nixos/modules/services/networking/multipath.nix
index 1a44184ff6dc..7daf479ae6a4 100644
--- a/nixos/modules/services/networking/multipath.nix
+++ b/nixos/modules/services/networking/multipath.nix
@@ -12,11 +12,9 @@ let
     )
   );
 
-  addCheckDesc = desc: elemType: check: types.addCheck elemType check
-    // { description = "${elemType.description} (with check: ${desc})"; };
   hexChars = stringToCharacters "0123456789abcdef";
   isHexString = s: all (c: elem c hexChars) (stringToCharacters (toLower s));
-  hexStr = addCheckDesc "hexadecimal string" types.str isHexString;
+  hexStr = types.addCheckDesc "hexadecimal string" types.str isHexString;
 
 in {
 
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index d68edd8d7d39..dbd2a07a313e 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -5,11 +5,8 @@ with utils;
 
 let
 
-  addCheckDesc = desc: elemType: check: types.addCheck elemType check
-    // { description = "${elemType.description} (with check: ${desc})"; };
-
   isNonEmpty = s: (builtins.match "[ \t\n]*" s) == null;
-  nonEmptyStr = addCheckDesc "non-empty" types.str isNonEmpty;
+  nonEmptyStr = types.addCheckDesc "non-empty" types.str isNonEmpty;
 
   fileSystems' = toposort fsBefore (attrValues config.fileSystems);
 
@@ -24,7 +21,7 @@ let
 
   specialFSTypes = [ "proc" "sysfs" "tmpfs" "ramfs" "devtmpfs" "devpts" ];
 
-  nonEmptyWithoutTrailingSlash = addCheckDesc "non-empty without trailing slash" types.str
+  nonEmptyWithoutTrailingSlash = types.addCheckDesc "non-empty without trailing slash" types.str
     (s: isNonEmpty s && (builtins.match ".+/" s) == null);
 
   coreFileSystemOpts = { name, config, ... }: {
