From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/types: Allow submoduleWith to pass different evalModules
Date: Sun, 27 Sep 2020 15:29:58 +0000
Message-ID: <98952.patch.123573b3a2a9@nixpkgs.nixlore.dev>
In-Reply-To: <98952@nixpkgs.nixlore.dev>
References: <98952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98952/commits/123573b3a2a930cbbba7a7160121738641524955
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows evaluating modules with older lib versions
---
 lib/tests/modules.sh                          |  3 +++
 lib/tests/modules/submoduleWithLib.nix        | 13 +++++++++++++
 lib/types.nix                                 | 13 +++++++++++--
 nixos/doc/manual/development/option-types.xml |  9 +++++++++
 4 files changed, 36 insertions(+), 2 deletions(-)
 create mode 100644 lib/tests/modules/submoduleWithLib.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 176c20a28419..526a2fac9117 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -179,6 +179,9 @@ checkConfigOutput "true" config.submodule.outer ./declare-submoduleWith-modules.
 ## Paths should be allowed as values and work as expected
 checkConfigOutput "true" config.submodule.enable ./declare-submoduleWith-path.nix
 
+## evalModules should be settable
+checkConfigOutput 10 config.submodule.value ./submoduleWithLib.nix
+
 # Check the file location information is propagated into submodules
 checkConfigOutput the-file.nix config.submodule.internalFiles.0 ./submoduleFiles.nix
 
diff --git a/lib/tests/modules/submoduleWithLib.nix b/lib/tests/modules/submoduleWithLib.nix
new file mode 100644
index 000000000000..a011b366ff34
--- /dev/null
+++ b/lib/tests/modules/submoduleWithLib.nix
@@ -0,0 +1,13 @@
+{ lib, ... }: {
+  options.submodule = lib.mkOption {
+    default = {};
+    type = lib.types.submoduleWith {
+      evalModules = ((import ../..).extend (self: super: { value = 10; })).evalModules;
+      modules = [ ({ lib, ... }: {
+        options.value = lib.mkOption {
+          default = lib.value;
+        };
+      })];
+    };
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 93b42c89c2d6..6a88c1ad51a7 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -408,11 +408,11 @@ rec {
 
     submoduleWith =
       { modules
+      , evalModules ? lib.modules.evalModules
       , specialArgs ? {}
       , shorthandOnlyDefinesConfig ? false
       }@attrs:
       let
-        inherit (lib.modules) evalModules;
 
         allModules = defs: modules ++ imap1 (n: { value, file }:
           if isAttrs value && shorthandOnlyDefinesConfig
@@ -423,7 +423,8 @@ rec {
         freeformType = (evalModules {
           inherit modules specialArgs;
           args.name = "‹name›";
-        })._module.freeformType;
+        })._module.freeformType or null;
+        # `or null` in case the given evalModules doesn't have that attribute yet
 
       in
       mkOptionType rec {
@@ -472,6 +473,10 @@ rec {
             modules = modules;
             specialArgs = specialArgs;
             shorthandOnlyDefinesConfig = shorthandOnlyDefinesConfig;
+          } // optionalAttrs (attrs ? evalModules) {
+            # We need to be able to detect whether evalModules was set or not in
+            # the binOp function, to throw an error if it was set multiple times
+            inherit (attrs) evalModules;
           };
           binOp = lhs: rhs: {
             modules = lhs.modules ++ rhs.modules;
@@ -484,6 +489,10 @@ rec {
               if lhs.shorthandOnlyDefinesConfig == rhs.shorthandOnlyDefinesConfig
               then lhs.shorthandOnlyDefinesConfig
               else throw "A submoduleWith option is declared multiple times with conflicting shorthandOnlyDefinesConfig values";
+          } // optionalAttrs (lhs ? evalModules || rhs ? evalModules) {
+            evalModules = if lhs ? evalModules && rhs ? evalModules
+              then throw "A submoduleWith option is declared multiple times with conflicting evalModules values"
+              else lhs.evalModules or rhs.evalModules;
           };
         };
       };
diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
index 3d2191e2f3f3..25013918bd31 100644
--- a/nixos/doc/manual/development/option-types.xml
+++ b/nixos/doc/manual/development/option-types.xml
@@ -319,6 +319,7 @@
      <term>
        <varname>types.submoduleWith</varname> {
         <replaceable>modules</replaceable>,
+        <replaceable>evalModules</replaceable> ? lib.evalModules,
         <replaceable>specialArgs</replaceable> ? {},
         <replaceable>shorthandOnlyDefinesConfig</replaceable> ? false }
      </term>
@@ -335,6 +336,14 @@
                Only options defined with this argument are included in rendered documentation.
              </para></note>
            </para></listitem>
+           <listitem><para>
+             <replaceable>evalModules</replaceable>
+             The function used to evaluate the given modules. This can be set to a
+             <literal>lib.evalModules</literal> from another nixpkgs version if
+             the modules require that version for evaluation. This also causes
+             the <literal>lib</literal> module argument for the submodules to
+             point to the <literal>lib</literal> from <literal>evalModules</literal>.
+           </para></listitem>
            <listitem><para>
              <replaceable>specialArgs</replaceable>
              An attribute set of extra arguments to be passed to the module functions.
