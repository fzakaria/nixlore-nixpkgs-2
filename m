From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] texlive.buildTeXLivePackage: add setup hook
Date: Fri, 25 Aug 2023 19:06:16 +0000
Message-ID: <251434.patch.0d615e5bcd35@nixpkgs.nixlore.dev>
In-Reply-To: <251434@nixpkgs.nixlore.dev>
References: <251434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434/commits/0d615e5bcd3531a110fc4d0e76c8a72ed119a3d9
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setup hook makes most packages usable as build inputs and raises an
evaluation error for those that are not safe for use outside of
texlive.combine.
---
 .../tex/texlive/build-texlive-package.nix     | 71 +++++++++++++++++--
 .../tools/typesetting/tex/texlive/combine.nix |  2 +
 .../tools/typesetting/tex/texlive/default.nix |  2 +-
 .../typesetting/tex/texlive/env-setup-hook.sh |  6 ++
 .../tex/texlive/package-setup-hook.sh         |  9 +++
 .../tex/texlive/tlpdb-overrides.nix           |  3 +
 6 files changed, 88 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/tools/typesetting/tex/texlive/package-setup-hook.sh

diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
index 16629663da6a6..199fdfa93d86a 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchurl
+, makeSetupHook
 , runCommand
 
   # script interpreters
@@ -40,6 +41,7 @@ lib.makeOverridable({ pname
 , hasRunfiles ? false
 , hasTlpkg ? false
 , extraNativeBuildInputs ? [ ]
+, allowedAsBuildInput ? true
 , ...
 }@args:
 
@@ -63,9 +65,23 @@ let
     lib.optional hasSource texsource ++
     lib.optional hasTlpkg tlpkg ++
     lib.optional hasManpages man ++
-    lib.optional hasInfo info;
+    lib.optional hasInfo info # ++
+    # avoid evaluation errors when building drv.all
+    # skip dev to improve evaluation performance
+    # lib.optional (! disallowedAsBuildInput) dev
+  ;
   outputs = lib.catAttrs "tlOutputName" all;
 
+  # main output (fall back to attribute set tex if there are no derivations)
+  mainDrv = builtins.removeAttrs
+    (if hasBinfiles then bin else if hasRunfiles then tex
+    else if hasDocfiles then texdoc else if hasTlpkg then tlpkg else tex)
+    # skip man, info as they only exist if that texdoc is a derivation
+    # skip dev to improve evaluation performance
+    # TODO the 'equivalent' version below causes a segmentation fault
+    # (lib.head (all ++ [ tex ]))
+    [ "outputSpecified" ];
+
   # emulate multi-output derivation plus additional metadata
   # (out is handled in mkContainer)
   passthru = {
@@ -73,11 +89,12 @@ let
     revision = toString revision + extraRevision;
     version = version + extraVersion;
     outputSpecified = true;
-    inherit tex;
+    inherit dev tex;
   } // lib.optionalAttrs (args ? deps) { tlDeps = args.deps; }
   // lib.optionalAttrs (args ? formats) { inherit (args) formats; }
   // lib.optionalAttrs hasHyphens { inherit hasHyphens; }
   // lib.optionalAttrs (args ? postactionScript) { inherit (args) postactionScript; }
+  // lib.optionalAttrs (! args.allowedAsBuildInput or true) { inherit allowedAsBuildInput; }
   // lib.optionalAttrs hasDocfiles { texdoc = texdoc; }
   // lib.optionalAttrs hasSource { texsource = texsource; }
   // lib.optionalAttrs hasTlpkg { tlpkg = tlpkg; }
@@ -154,7 +171,7 @@ let
       passthru = passthru // { tlOutputName = "out"; };
       # shebang interpreters
       buildInputs = (args.extraBuildInputs or [ ]) ++ [ bash perl ] ++ (lib.attrVals (args.scriptExts or [ ]) extToInput);
-        nativeBuildInputs = extraNativeBuildInputs;
+      nativeBuildInputs = extraNativeBuildInputs;
       # absolute scripts folder
       scriptsFolder = lib.optionalString (tex ? outPath) (tex.outPath + "/scripts/" + args.scriptsFolder or pname);
       # binaries info
@@ -194,5 +211,51 @@ let
       mkdir -p "$out"/share
       ln -s {"$texdoc"/doc,"$out"/share}/info
     '';
+
+  # most packages can be used as build inputs by adding their path to TEXMFAUXTREES
+  # exceptions are:
+  # - format binaries, which must be provided by a combined build input
+  # - hyphenation patterns, which cause formats to be rebuilt
+  # - occasional packages that look up in TEXMFROOT or similar
+
+  hasEnabledFormats = p: lib.any (f: f.enable or true) p.formats or [ ];
+
+  # resolve transitive dependencies instead of chaining propagated inputs for
+  # performance and because TeX Live has cyclic dependencies
+  # note that within TeX Live, it is safe to assume that distinct packages have
+  # distinct pname's
+  transitiveDeps = let key = p: { key = p.pname; inherit p; }; in
+    lib.catAttrs "p" (builtins.genericClosure {
+      startSet = [{ key = pname; p = tex; }];
+      # if a format is a transitive dependency, we may assume it will be
+      # provided by another combined build input
+      operator = item: builtins.map key (lib.filter (p: ! hasEnabledFormats p) item.p.tlDeps or [ ]);
+    });
+
+  # emit error if dev is evaluated on packages that cannot be used as inputs
+  # for clarity, emit error also if the package itself provides formats
+  disallowedAsBuildInput = hasEnabledFormats args
+    || lib.any (p: ! p.allowedAsBuildInput or true || p.hasHyphens or false) transitiveDeps;
+
+  # add tex folders to TEXMFAUXTREES
+  dev = let container =
+    if disallowedAsBuildInput then
+      builtins.throw "The TeX Live package '${pname}' and/or its dependencies cannot be used as a build input. Please add '${pname}' to texlive.combine instead."
+    else
+      makeSetupHook
+        {
+          # TODO switch to simpler "${name}-dev" (requires a rebuild)
+          name = "texlive-${pname}.dev-${version}${extraVersion}";
+          inherit meta;
+          passthru = passthru // { tlOutputName = "dev"; };
+          # binaries of dependencies but no other dev's to avoid infinite recursion
+          propagatedBuildInputs = lib.catAttrs "out" transitiveDeps;
+          substitutions = {
+            texFolders = lib.escapeShellArgs
+              (builtins.filter lib.isDerivation (lib.catAttrs "tex" transitiveDeps));
+          };
+        } ./package-setup-hook.sh; in
+    builtins.removeAttrs container [ "out" ] // lib.optionalAttrs hasBinfiles { out = bin; };
+
 in
-builtins.removeAttrs (if hasBinfiles then bin else tex) [ "outputSpecified" ])
+mainDrv)
diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index 3692d0a39bb58..9ec160d65610d 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -163,6 +163,7 @@ in (buildEnv {
     # patch texmf-dist  -> $TEXMFDIST
     # patch texmf-local -> $out/share/texmf-local
     # patch texmf.cnf   -> $TEXMFSYSVAR/web2c/texmf.cnf
+    # add TEXMFAUXTREES to texmfcnf.lua to support setup hooks
     # TODO: perhaps do lua actions?
     # tried inspiration from install-tl, sub do_texmf_cnf
   ''
@@ -174,6 +175,7 @@ in (buildEnv {
         -e "s,\(TEXMFSYSVAR[ ]*=[ ]*\)[^\,]*,\1\"$TEXMFSYSVAR\",g" \
         -e "s,\(TEXMFSYSCONFIG[ ]*=[ ]*\)[^\,]*,\1\"$TEXMFSYSCONFIG\",g" \
         -e "s,\(TEXMFLOCAL[ ]*=[ ]*\)[^\,]*,\1\"$out/share/texmf-local\",g" \
+        -e 's/\$TEXMFHOME,!!\$TEXMFSYSCONFIG/$TEXMFAUXTREES,$TEXMFHOME,!!$TEXMFSYSCONFIG/g' \
         -e "s,\$SELFAUTOLOC,$out,g" \
         -e "s,selfautodir:/,$out/share/,g" \
         -e "s,selfautodir:,$out/share/,g" \
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 4690014c822dd..7bb7df0f3db20 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -89,7 +89,7 @@ let
   fixedHashes = lib.optionalAttrs useFixedHashes (import ./fixed-hashes.nix);
 
   buildTeXLivePackage = import ./build-texlive-package.nix {
-    inherit lib fetchurl runCommand bash jdk perl python3 ruby snobol4 tk;
+    inherit lib fetchurl makeSetupHook runCommand bash jdk perl python3 ruby snobol4 tk;
     texliveBinaries = bin;
   };
 
diff --git a/pkgs/tools/typesetting/tex/texlive/env-setup-hook.sh b/pkgs/tools/typesetting/tex/texlive/env-setup-hook.sh
index 558012b891f49..0655fe44e29a6 100644
--- a/pkgs/tools/typesetting/tex/texlive/env-setup-hook.sh
+++ b/pkgs/tools/typesetting/tex/texlive/env-setup-hook.sh
@@ -5,3 +5,9 @@ fi
 if [[ -z "${FONTCONFIG_FILE+set}" ]] ; then
   export FONTCONFIG_FILE='@fontconfigFile@'
 fi
+
+# add trailing colon, unless there is already an empty entry
+# (see Kpathsea manual 5.3.1 Default expansion)
+if [[ -z "${TEXMFAUXTREES+set}" || ":${TEXMFAUXTREES-}:" != *::* ]] ; then
+  export TEXMFAUXTREES="${TEXMFAUXTREES-}:"
+fi
diff --git a/pkgs/tools/typesetting/tex/texlive/package-setup-hook.sh b/pkgs/tools/typesetting/tex/texlive/package-setup-hook.sh
new file mode 100644
index 0000000000000..d48e7cc00775d
--- /dev/null
+++ b/pkgs/tools/typesetting/tex/texlive/package-setup-hook.sh
@@ -0,0 +1,9 @@
+{
+  local texFolder
+  local texFolders
+  texFolders=(@texFolders@)
+  for texFolder in "${texFolders[@]}" ; do
+    addToSearchPath TEXMFAUXTREES "$texFolder//"
+  done
+}
+export TEXMFAUXTREES
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
index 48ceab38024b3..1b1ca0b177600 100644
--- a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
+++ b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
@@ -340,6 +340,9 @@ in lib.recursiveUpdate orig rec {
 
   #### misc
 
+  # chktex looks up config in CHKTEX_CONFIG, TEXMFMAIN, regardless of TEXMFAUXTREES
+  chktex.allowedAsBuildInput = false;
+
   # tlpdb lists license as "unknown", but the README says lppl13: http://mirrors.ctan.org/language/arabic/arabi-add/README
   arabi-add.license = [  "lppl13c" ];
 
