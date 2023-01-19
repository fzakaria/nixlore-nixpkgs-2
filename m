From: "Boey Maun Suang" <boeyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xmlada: Fix Darwin dylib refs and install names
Date: Thu, 19 Jan 2023 05:29:46 +0000
Message-ID: <211526.patch.1ab2346adabc@nixpkgs.nixlore.dev>
In-Reply-To: <211526@nixpkgs.nixlore.dev>
References: <211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211526/commits/1ab2346adabc2d294196a95bb8ef29af5a7fdf3e
X-GitHub-Login: boeyms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/ada/xmlada/default.nix          |   5 +
 .../ada/xmlada/fix-darwin-dylib-names.patch   | 110 ++++++++++++++++++
 2 files changed, 115 insertions(+)
 create mode 100644 pkgs/development/libraries/ada/xmlada/fix-darwin-dylib-names.patch

diff --git a/pkgs/development/libraries/ada/xmlada/default.nix b/pkgs/development/libraries/ada/xmlada/default.nix
index e80371e092e8..c6e3fc7ba67d 100644
--- a/pkgs/development/libraries/ada/xmlada/default.nix
+++ b/pkgs/development/libraries/ada/xmlada/default.nix
@@ -5,6 +5,7 @@
 # use gprbuild-boot since gprbuild proper depends
 # on this xmlada derivation.
 , gprbuild-boot
+, fixGPRBuildDarwinDylibNames
 }:
 
 stdenv.mkDerivation rec {
@@ -22,6 +23,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     gnat
     gprbuild-boot
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixGPRBuildDarwinDylibNames ];
+
+  patches = [
+    ./fix-darwin-dylib-names.patch
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/ada/xmlada/fix-darwin-dylib-names.patch b/pkgs/development/libraries/ada/xmlada/fix-darwin-dylib-names.patch
new file mode 100644
index 000000000000..122250adc37c
--- /dev/null
+++ b/pkgs/development/libraries/ada/xmlada/fix-darwin-dylib-names.patch
@@ -0,0 +1,110 @@
+diff --git a/dom/xmlada_dom.gpr b/dom/xmlada_dom.gpr
+index 3dde341..3e76b80 100644
+--- a/dom/xmlada_dom.gpr
++++ b/dom/xmlada_dom.gpr
+@@ -31,8 +31,15 @@ project XmlAda_Dom is
+    for Library_Kind use XmlAda_Shared.Library_Type;
+    for Object_Dir  use "obj/" & Project'Library_Kind;
+    for Library_Dir use "lib/" & Project'Library_Kind;
+-   for Library_Version use "lib" & Project'Library_Name
+-      & XmlAda_Shared.So_Ext & "." & XmlAda_Shared.Version;
++
++   case XmlAda_Shared.So_Ext is
++      when ".dylib" =>
++         for Library_Version use "lib" & Project'Library_Name
++            & "." & XmlAda_Shared.Version & XmlAda_Shared.So_Ext;
++      when others =>
++         for Library_Version use "lib" & Project'Library_Name
++            & XmlAda_Shared.So_Ext & "." & XmlAda_Shared.Version;
++   end case;
+ 
+    package Builder  renames XmlAda_Shared.Builder;
+    package Compiler renames XmlAda_Shared.Compiler;
+diff --git a/input_sources/xmlada_input.gpr b/input_sources/xmlada_input.gpr
+index caed6f6..4d79535 100644
+--- a/input_sources/xmlada_input.gpr
++++ b/input_sources/xmlada_input.gpr
+@@ -30,8 +30,15 @@ project XmlAda_Input is
+    for Library_Kind use XmlAda_Shared.Library_Type;
+    for Object_Dir  use "obj/" & Project'Library_Kind;
+    for Library_Dir use "lib/" & Project'Library_Kind;
+-   for Library_Version use "lib" & Project'Library_Name
+-      & XmlAda_Shared.So_Ext & "." & XmlAda_Shared.Version;
++
++   case XmlAda_Shared.So_Ext is
++      when ".dylib" =>
++         for Library_Version use "lib" & Project'Library_Name
++            & "." & XmlAda_Shared.Version & XmlAda_Shared.So_Ext;
++      when others =>
++         for Library_Version use "lib" & Project'Library_Name
++            & XmlAda_Shared.So_Ext & "." & XmlAda_Shared.Version;
++   end case;
+ 
+    package Builder  renames XmlAda_Shared.Builder;
+    package Compiler renames XmlAda_Shared.Compiler;
+diff --git a/sax/xmlada_sax.gpr b/sax/xmlada_sax.gpr
+index 3df4151..401f213 100644
+--- a/sax/xmlada_sax.gpr
++++ b/sax/xmlada_sax.gpr
+@@ -31,8 +31,15 @@ project XmlAda_Sax is
+    for Library_Kind use XmlAda_Shared.Library_Type;
+    for Object_Dir  use "obj/" & Project'Library_Kind;
+    for Library_Dir use "lib/" & Project'Library_Kind;
+-   for Library_Version use "lib" & Project'Library_Name
+-      & XmlAda_Shared.So_Ext & "." & XmlAda_Shared.Version;
++
++   case XmlAda_Shared.So_Ext is
++      when ".dylib" =>
++         for Library_Version use "lib" & Project'Library_Name
++            & "." & XmlAda_Shared.Version & XmlAda_Shared.So_Ext;
++      when others =>
++         for Library_Version use "lib" & Project'Library_Name
++            & XmlAda_Shared.So_Ext & "." & XmlAda_Shared.Version;
++   end case;
+ 
+    package Builder  renames XmlAda_Shared.Builder;
+    package Compiler renames XmlAda_Shared.Compiler;
+diff --git a/schema/xmlada_schema.gpr b/schema/xmlada_schema.gpr
+index 139d4da..b8b1614 100644
+--- a/schema/xmlada_schema.gpr
++++ b/schema/xmlada_schema.gpr
+@@ -32,8 +32,15 @@ project XmlAda_Schema is
+    for Library_Kind use XmlAda_Shared.Library_Type;
+    for Object_Dir  use "obj/" & Project'Library_Kind;
+    for Library_Dir use "lib/" & Project'Library_Kind;
+-   for Library_Version use "lib" & Project'Library_Name
+-      & XmlAda_Shared.So_Ext & "." & XmlAda_Shared.Version;
++
++   case XmlAda_Shared.So_Ext is
++      when ".dylib" =>
++         for Library_Version use "lib" & Project'Library_Name
++            & "." & XmlAda_Shared.Version & XmlAda_Shared.So_Ext;
++      when others =>
++         for Library_Version use "lib" & Project'Library_Name
++            & XmlAda_Shared.So_Ext & "." & XmlAda_Shared.Version;
++   end case;
+ 
+    package Builder  renames XmlAda_Shared.Builder;
+    package Compiler renames XmlAda_Shared.Compiler;
+diff --git a/unicode/xmlada_unicode.gpr b/unicode/xmlada_unicode.gpr
+index bfd3f00..0673f10 100644
+--- a/unicode/xmlada_unicode.gpr
++++ b/unicode/xmlada_unicode.gpr
+@@ -29,8 +29,15 @@ project XmlAda_Unicode is
+    for Library_Kind use XmlAda_Shared.Library_Type;
+    for Object_Dir  use "obj/" & Project'Library_Kind;
+    for Library_Dir use "lib/" & Project'Library_Kind;
+-   for Library_Version use "lib" & Project'Library_Name
+-      & XmlAda_Shared.So_Ext & "." & XmlAda_Shared.Version;
++
++   case XmlAda_Shared.So_Ext is
++      when ".dylib" =>
++         for Library_Version use "lib" & Project'Library_Name
++            & "." & XmlAda_Shared.Version & XmlAda_Shared.So_Ext;
++      when others =>
++         for Library_Version use "lib" & Project'Library_Name
++            & XmlAda_Shared.So_Ext & "." & XmlAda_Shared.Version;
++   end case;
+ 
+    package Builder  renames XmlAda_Shared.Builder;
+    package Compiler renames XmlAda_Shared.Compiler;
