From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] build-support: add src-inspector tools
Date: Fri, 01 Jul 2022 21:31:36 +0000
Message-ID: <179845.patch.7af18a869666@nixpkgs.nixlore.dev>
In-Reply-To: <179845@nixpkgs.nixlore.dev>
References: <179845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179845/commits/7af18a869666eae5c472b1ec46ab7896d806620f
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these are tools to firstly inspect the contents of source archives
for likely binary code and generate a report json structure for an
attrset of packages.

an inspectedSrcTypesJSONExtension function can then be used to apply
these inspected sourceTypes to an attrset of packages using the
mkExtension mechanism
---
 pkgs/build-support/src-inspector.nix | 134 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |   2 +
 2 files changed, 136 insertions(+)
 create mode 100644 pkgs/build-support/src-inspector.nix

diff --git a/pkgs/build-support/src-inspector.nix b/pkgs/build-support/src-inspector.nix
new file mode 100644
index 000000000000..fb0a02cc314a
--- /dev/null
+++ b/pkgs/build-support/src-inspector.nix
@@ -0,0 +1,134 @@
+{ lib
+, stdenv
+, unzip
+, runCommand
+, writeText
+, jq
+}:
+
+let
+  mkSrcInspection = src: stdenv.mkDerivation {
+    name = "${src.name or "unknown"}-inspection";
+    inherit src;
+    sourceRoot = ".";
+
+    preUnpack = ''
+      # a wheel is just a zip file
+      if [[ "$src" = *.whl ]] ; then
+        origSrc="$src"
+        src="$(mktemp -d)/src.zip"
+        ln -s "$origSrc" "$src"
+      fi
+    '';
+
+    nativeBuildInputs = [ unzip ];
+
+    dontPatch = true;
+    dontConfigure = true;
+    dontBuild = true;
+    dontFixup = true;
+
+    installPhase = ''
+      mkdir -p $out
+      find . \
+        -type f \
+        -size +0c \
+        -name '*.jar' > $out/binaryBytecode || true
+      # detect ELF, Mach-O (+multi-arch), PE executables
+      find . \
+        -type f \
+        -size +0c \
+        -exec sed -e '1b p ; Q1 ; :p ; /^\x7fELF/Q0 ; /^[\xce\xcf]\xfa\xed\xfe/Q0 ; /^\xca\xfe\xba\xbe/Q0 ; /^MZ/Q0 ; Q1' '{}' ';' \
+        -print > $out/binaryNativeCode || true
+    '';
+  };
+
+  inspectAllSrcs = allSourceFiles: builtins.mapAttrs (_: mkSrcInspection) allSourceFiles;
+
+in rec {
+  /* Generate a json structure of suspected non-source file contents used by
+     packages in attrs pkgsForInspection.
+
+     Results of the form:
+
+     {
+       "package-attr": {
+         "src-name": {
+           "source-type-name": [
+             "./file/path/in/src"
+           ]
+         }
+       }
+     }
+
+     Packages are expected to have a passthru named `allSourceFiles`, exposing
+     all upstream source files used by the package as an attrset.
+  */
+  mkSrcInspectionReportJSON = pkgsForInspection: runCommand "src-inspection-report.json" {
+    nativeBuildInputs = [ jq ];
+    pkgsInspectionsJson = writeText "pkgs-inspections.json" (
+      builtins.toJSON (builtins.mapAttrs (name: drv:
+        if (builtins.tryEval (drv.drvPath or null)).success && lib.isDerivation drv && drv ? allSourceFiles
+        then (inspectAllSrcs drv.allSourceFiles)
+        else {}
+      ) pkgsForInspection)
+    );
+  } ''
+    suspectedFilesJsonL="$(mktemp)"
+
+    # generate a separate object for each suspected file seen
+    jq -cr 'to_entries | .[] | . as $pkg | .value
+      | to_entries | .[] | . as $src | .value
+      | @sh "export pkgKey=\($pkg.key) srcKey=\($src.key) inspDir=\(.)"' "$pkgsInspectionsJson" | while read -r varDefs ; do
+      eval "$varDefs"  # unpack variables
+
+      find "$inspDir" -type f -size +0c | while read -r inspectionFile ; do
+        while read -r suspectedFile ; do
+          export suspectedFile suspectedSrcType="$(basename $inspectionFile)"
+
+          jq -cn '{(env.pkgKey): {(env.srcKey): {(env.suspectedSrcType): {(env.suspectedFile): true}}}}' \
+            >> $suspectedFilesJsonL
+        done < $inspectionFile
+      done
+    done
+
+    # merge json-lines to a single final report object
+    jq 'reduce .[] as $item ({}; . * $item) | .[][][] |= keys' -s $suspectedFilesJsonL > $out
+  '';
+
+  /* Generate an aggregated structure of suspected sourceTypes for packages in
+     pkgsForInspection based on the contents of their source files.
+
+     Results of the form:
+
+     {
+       "package-attr": [
+         "source-type-name"
+       ]
+     }
+
+     suitable for use with `applyInspectedSrcTypesJSON`. See mkSrcInspectionReportJSON
+     for more details.
+  */
+  mkInspectedSrcTypesJSON = pkgsForInspection: runCommand "inspected-src-types.json" {
+    nativeBuildInputs = [ jq ];
+    reportJSON = mkSrcInspectionReportJSON pkgsForInspection;
+  } ''
+    jq '.[] |= ([.[] | keys] | flatten | unique)' "$reportJSON" > "$out"
+  '';
+
+  /* Supplied with the path of a json file containing suspected sourceTypes
+     (as generated by mkInspectedSrcTypesJSON), returns an extension-function
+     suitable for applying to an attrset of packages.
+  */
+  inspectedSrcTypesJSONExtension = jsonPath: self: super: builtins.mapAttrs (key: value: let
+      inspectedSrcTypes = builtins.fromJSON (builtins.readFile jsonPath);
+    in
+      (if inspectedSrcTypes ? ${key} then value.overrideAttrs (oldAttrs: {
+        meta = {
+          sourceProvenance = (oldAttrs.meta.sourceProvenance or [])
+            ++ (builtins.map (s: lib.sourceTypes.${s}) inspectedSrcTypes.${key});
+        } // (oldAttrs.meta or {});
+      }) else value)
+  ) super;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23059a6c9b37..e55e1893214e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16812,6 +16812,8 @@ with pkgs;
 
   monoDLLFixer = callPackage ../build-support/mono-dll-fixer { };
 
+  inherit (callPackage ../build-support/src-inspector.nix {}) mkSrcInspectionReportJSON mkInspectedSrcTypesJSON inspectedSrcTypesJSONExtension;
+
   roslyn = callPackage ../development/compilers/roslyn { };
 
   msbuild = callPackage ../development/tools/build-managers/msbuild { };
