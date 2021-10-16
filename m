From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] qt6.qtModule: add splitBuildInstall
Date: Sat, 16 Oct 2021 14:45:30 +0000
Message-ID: <141883.patch.2ab842b6a6cc@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/2ab842b6a6ccb22ce855ac70f88b7a137b1b17c9
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/qtModule.nix  | 56 ++++++++++-
 .../qt-6/split-build-install.export.sh        | 81 ++++++++++++++++
 .../qt-6/split-build-install.import.sh        | 97 +++++++++++++++++++
 3 files changed, 231 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-6/split-build-install.export.sh
 create mode 100644 pkgs/development/libraries/qt-6/split-build-install.import.sh

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index 6fb64a2abe6c..82932cc1cc31 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -2,15 +2,37 @@
 
 { self, srcs, patches ? [] }:
 
-args:
+argsRaw:
 
 let
+  # TODO maybe rename: splitBuildInstall -> splitInstall
+  # the splitInstall attrset holds all attributes
+  # for "drv2" = the "install from cached build" derivation
+  argsFull = { splitBuildInstall = null; } // argsRaw;
+  args = builtins.removeAttrs argsFull [ "splitBuildInstall" ];
+  splitBuildInstallEnabled = argsFull.splitBuildInstall != null;
   inherit (args) pname;
   version = args.version or srcs.${pname}.version;
   src = args.src or srcs.${pname}.src;
 in
 
-mkDerivation (args // {
+let
+drv1 = mkDerivation (args // {
+
+  # when splitting, disable all phases after buildPhase
+  # https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1305
+  dontCheck = splitBuildInstallEnabled;
+  dontInstall = splitBuildInstallEnabled;
+  dontFixup = splitBuildInstallEnabled;
+  dontInstallCheck = splitBuildInstallEnabled;
+  dontDist = splitBuildInstallEnabled;
+  postPhases = if splitBuildInstallEnabled then "splitBuildInstallLoad splitBuildInstallExport" else "";
+
+  # TODO better? how to load "hooks" for mkDerivation?
+  splitBuildInstallLoad = ''
+    . ${./split-build-install.export.sh}
+  '';
+
   inherit pname version src;
   patches = args.patches or patches.${pname} or [];
 
@@ -143,4 +165,32 @@ mkDerivation (args // {
     maintainers = with maintainers; [ qknight ttuegel periklis bkchr ];
     platforms = platforms.unix;
   } // (args.meta or {});
-})
+});
+in
+
+if (!splitBuildInstallEnabled) then drv1
+else mkDerivation (drv1.drvAttrs // {
+  src = drv1.out;
+  prePhases = "splitBuildInstallLoad splitBuildInstallImport";
+  postPhases = "";
+
+  # TODO better? how to load "hooks" for mkDerivation?
+  # separate script for import, to avoid rebuilds
+  splitBuildInstallLoad = ''
+    . ${./split-build-install.import.sh}
+  '';
+
+  # when splitting, disable all phases before buildPhase
+  # https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1305
+  dontUnpack = true;
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  # enable all install phases
+  dontCheck = false;
+  dontInstall = false;
+  dontFixup = false;
+  dontInstallCheck = false;
+  dontDist = false;
+} // argsFull.splitBuildInstall)
diff --git a/pkgs/development/libraries/qt-6/split-build-install.export.sh b/pkgs/development/libraries/qt-6/split-build-install.export.sh
new file mode 100644
index 000000000000..ae5567217add
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/split-build-install.export.sh
@@ -0,0 +1,81 @@
+#!/bin/bash
+
+splitBuildInstallExport() {
+
+  echo "splitBuildInstallExport: copying /build to $out"
+  cp -r /build $out
+
+  echo "splitBuildInstallExport: creating empty outputs"
+  # fix: builder failed to produce output path for output 'bin'
+  for o in $outputs; do
+    [ "$o" != 'out' ] && mkdir -v ${!o}
+    # TODO generalize default output name
+  done
+
+  variables=""
+
+  variables+="sourceRoot=$sourceRoot"$'\n'
+
+  #suffixEscaped=$(echo $out | sha512sum -) # random
+  #suffixEscaped=${suffixEscaped:0:11}
+  #variables+="suffixEscaped=$suffixEscaped"$'\n'
+
+  suffix="-$name"
+  suffixLength=${#suffix}
+  variables+="suffix=$suffix"$'\n'
+
+  suffixEscaped=$(echo $out | sha512sum -) # random
+  suffixEscaped=${suffixEscaped:0:$suffixLength}
+  variables+="suffixEscaped=$suffixEscaped"$'\n'
+
+  echo "splitBuildInstallExport: replacing suffix:"
+  echo "  a: $suffix"
+  echo "  b: $suffixEscaped"
+
+  # set outHash binHash devHash
+  for o in $outputs; do
+    p=${!o}
+    h=${p:11:32}
+    declare ${o}Hash=$h
+    variables+="${o}Hash=$h"$'\n' # cache for drv2
+  done
+
+  echo "splitBuildInstallExport: storing variables in $out/splitBuildInstall.variables.sh"
+  echo "$variables" >$out/splitBuildInstall.variables.sh
+
+  # a: /nix/store/a3vjswd3i42xy5hzxras78z0m40g9jk7-qtbase-6.2.0
+  # b: /nix/store/a3vjswd3i42xy5hzxras78z0m40g9jk7xxxxxxxxxxxxx
+  #               ^ outHash: 32 chars             ^ suffixEscaped: variable length
+
+  regex="s,("
+  isFirst=true
+  for o in $outputs; do
+    k=${o}Hash
+    h=${!k}
+    if $isFirst; then isFirst=false; else regex+='|'; fi
+    regex+=$h
+  done
+  regex+=")$suffix,\1$suffixEscaped,g w /dev/stdout"
+
+  echo "splitBuildInstallExport: debug: regex = $regex"
+
+  # note: the output paths also appear in binary files = *.so, etc
+  # so we use the same length as the original path
+  # tr -d '\0': fix "ignored null byte" when replacing binary files
+  touch $out/splitBuildInstall.patchedFiles.txt
+  (
+    cd $out
+    find . -type f | while read f; do
+      if [ -n "$(sed -i -E "$regex" "$f" | tr -d '\0')" ]; then
+        # file was replaced
+        echo "$f" >>$out/splitBuildInstall.patchedFiles.txt
+      fi
+    done
+  )
+  n=$(wc -l $out/splitBuildInstall.patchedFiles.txt | cut -d' ' -f1)
+  if [ "$n" = '0' ]; then
+    echo "splitBuildInstallExport: fatal error: no install paths were replaced"
+    exit 1
+  fi
+  echo "splitBuildInstallExport: replaced install paths in $n files. see $out/splitBuildInstall.patchedFiles.txt"
+}
diff --git a/pkgs/development/libraries/qt-6/split-build-install.import.sh b/pkgs/development/libraries/qt-6/split-build-install.import.sh
new file mode 100644
index 000000000000..d5b8dc33b095
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/split-build-install.import.sh
@@ -0,0 +1,97 @@
+
+
+splitBuildInstallImport() {
+
+  echo "splitBuildInstallImport: installing from cached build $src"
+
+  # set: sourceRoot suffixEscaped outHash binHash devHash ...
+  echo "splitBuildInstallImport: sourcing $src/splitBuildInstall.variables.sh"
+  . $src/splitBuildInstall.variables.sh
+
+  echo "splitBuildInstallImport: copying cached build files ..."
+  t1=$(date +%s)
+  cp -r $src/$sourceRoot /build/
+  echo "splitBuildInstallImport: copying cached build files done in $(($(date +%s) - $t1)) seconds"
+
+  chmod -R +w /build
+
+  # set outHashNew binHashNew devHashNew ...
+  for o in $outputs; do
+    p=${!o}
+    h=${p:11:32}
+    declare ${o}HashNew=$h
+  done
+
+  # replace install paths
+  echo "splitBuildInstallImport: replacing output hashes:"
+  for o in $outputs; do
+    a=${o}Hash
+    b=${o}HashNew
+    echo "  $o: ${!a} -> ${!b}"
+  done
+
+  echo "splitBuildInstallImport: debug: regex:"
+  regexList=()
+  isFirst=true
+  for o in $outputs; do
+    k=${o}Hash
+    h=${!k}
+    if $isFirst; then isFirst=false; else regex+='|'; fi
+    regex="s,$outHash$suffixEscaped,$outHashNew$suffix,g"
+    echo "  $o: $regex"
+    regexList+=("$regex")
+  done
+
+  (
+    cd /build
+    cat $src/splitBuildInstall.patchedFiles.txt | while read f
+    do
+      [ "$f" = './env-vars' ] && continue
+      if [ ! -e "$f" ]; then
+        echo "splitBuildInstallImport: fatal error: no such file: $f"
+        exit 1
+      fi
+      if [ -z "$(
+        for regex in "${regexList[@]}"; do
+          sed -i -E "$regex w /dev/stdout" "$f" | tr -d '\0'
+        done
+      )" ]; then
+        echo "splitBuildInstallImport: fatal error: no paths replaced in $f"
+        exit 1
+      #else echo "replaced $(echo "$sedOutput" | wc -l | cut -d' ' -f1) paths in $f"
+      fi
+    done
+  )
+
+  # this is working
+  #if false; then
+  if true; then
+    # debug: verify patched output paths (slow)
+    regex=".{50}("
+    isFirst=true
+    for o in $outputs; do
+      k=${o}Hash
+      h=${!k}
+      if $isFirst; then isFirst=false; else regex+='|'; fi
+      regex+=$h
+    done
+    regex+=").{50}"
+
+    echo "splitBuildInstallImport: test replacement of old hashes ..."
+    echo "  regex = $regex"
+
+    grepResult="$(find /build -type f -not -path /build/env-vars -exec grep -HnEa "$regex" '{}' \;)"
+    if [ -n "$grepResult" ]; then
+      echo "splitBuildInstallImport: fatal error: some hashes were not replaced:"
+      echo "$grepResult"
+      exit 1
+    fi
+
+    echo "splitBuildInstallImport: debug: diff cmake_install.cmake:"
+    diff -u0 $src/$sourceRoot/build/cmake_install.cmake /build/$sourceRoot/build/cmake_install.cmake || true
+  fi
+
+  cd /build/$sourceRoot/build
+
+  set -o xtrace
+}
