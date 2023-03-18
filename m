From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] vscode-extensions.ms-vscode.cpptools: rename directory
Date: Sat, 18 Mar 2023 17:16:51 +0000
Message-ID: <221878.patch.684763fc3ed0@nixpkgs.nixlore.dev>
In-Reply-To: <221878@nixpkgs.nixlore.dev>
References: <221878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221878/commits/684763fc3ed0925d4fda1ebbbcf0bd9ea1e90b18
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/cpptools/default.nix    |  90 ----------
 .../extensions/cpptools/missing_elf_deps.sh   |  51 ------
 .../cpptools/package-activation-events.json   |  25 ---
 .../extensions/cpptools/update_helper.sh      | 165 ------------------
 .../editors/vscode/extensions/default.nix     |   2 +-
 .../extensions/ms-vscode.cpptools/default.nix |  90 ++++++++++
 .../ms-vscode.cpptools/missing_elf_deps.sh    |  51 ++++++
 .../package-activation-events.json            |  25 +++
 .../ms-vscode.cpptools/update_helper.sh       | 165 ++++++++++++++++++
 9 files changed, 332 insertions(+), 332 deletions(-)
 delete mode 100644 pkgs/applications/editors/vscode/extensions/cpptools/default.nix
 delete mode 100755 pkgs/applications/editors/vscode/extensions/cpptools/missing_elf_deps.sh
 delete mode 100644 pkgs/applications/editors/vscode/extensions/cpptools/package-activation-events.json
 delete mode 100755 pkgs/applications/editors/vscode/extensions/cpptools/update_helper.sh
 create mode 100644 pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
 create mode 100755 pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/missing_elf_deps.sh
 create mode 100644 pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/package-activation-events.json
 create mode 100755 pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/update_helper.sh

diff --git a/pkgs/applications/editors/vscode/extensions/cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/cpptools/default.nix
deleted file mode 100644
index 65f833a3fb74..000000000000
--- a/pkgs/applications/editors/vscode/extensions/cpptools/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{ lib, vscode-utils
-, fetchurl, writeScript, runtimeShell
-, jq, clang-tools
-, gdbUseFixed ? true, gdb # The gdb default setting will be fixed to specified. Use version from `PATH` otherwise.
-, autoPatchelfHook, makeWrapper, stdenv, lttng-ust, libkrb5, zlib
-}:
-
-/*
-  Note that this version of the extension still has some nix specific issues
-  which could not be fixed merely by patching (inside a C# dll).
-
-  In particular, the debugger requires either gnome-terminal or xterm. However
-  instead of looking for the terminal executable in `PATH`, for any linux platform
-  the dll uses an hardcoded path to one of these.
-
-  So, in order for debugging to work properly, you merely need to create symlinks
-  to one of these terminals at the appropriate location.
-
-  The good news is the the utility library is open source and with some effort
-  we could build a patched version ourselves. See:
-
-  <https://github.com/Microsoft/MIEngine/blob/2885386dc7f35e0f1e44827269341e786361f28e/src/MICore/TerminalLauncher.cs#L156>
-
-  Also, the extension should eventually no longer require an external terminal. See:
-
-  <https://github.com/Microsoft/vscode-cpptools/issues/35>
-
-  Once the symbolic link temporary solution taken, everything shoud run smootly.
-*/
-
-let
-  gdbDefaultsTo = if gdbUseFixed then "${gdb}/bin/gdb" else "gdb";
-in
-vscode-utils.buildVscodeMarketplaceExtension rec {
-  mktplcRef = {
-    name = "cpptools";
-    publisher = "ms-vscode";
-    version = "1.11.0";
-    sha256 = "c0725d3914aeb2515627691727455cc27e7a75031fa02ca957be02cc210bd64d";
-    arch = "linux-x64";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-  ];
-
-  buildInputs = [
-    jq
-    lttng-ust
-    libkrb5
-    zlib
-    stdenv.cc.cc.lib
-  ];
-
-  postPatch = ''
-    mv ./package.json ./package_orig.json
-
-    # 1. Add activation events so that the extension is functional. This listing is empty when unpacking the extension but is filled at runtime.
-    # 2. Patch `package.json` so that nix's *gdb* is used as default value for `miDebuggerPath`.
-    cat ./package_orig.json | \
-      jq --slurpfile actEvts ${./package-activation-events.json} '(.activationEvents) = $actEvts[0]' | \
-      jq '(.contributes.debuggers[].configurationAttributes | .attach , .launch | .properties.miDebuggerPath | select(. != null) | select(.default == "/usr/bin/gdb") | .default) = "${gdbDefaultsTo}"' > \
-      ./package.json
-
-    # Prevent download/install of extensions
-    touch "./install.lock"
-
-    # Clang-format from nix package.
-    mv ./LLVM/ ./LLVM_orig
-    mkdir "./LLVM/"
-    find "${clang-tools}" -mindepth 1 -maxdepth 1 | xargs ln -s -t "./LLVM"
-
-    # Patching binaries
-    chmod +x bin/cpptools bin/cpptools-srv bin/cpptools-wordexp debugAdapters/bin/OpenDebugAD7
-    patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so.1 ./debugAdapters/bin/libcoreclrtraceptprovider.so
-  '';
-
-  postFixup = lib.optionalString gdbUseFixed ''
-    wrapProgram $out/share/vscode/extensions/ms-vscode.cpptools/debugAdapters/bin/OpenDebugAD7 --prefix PATH : ${lib.makeBinPath [ gdb ]}
-  '';
-
-  meta = with lib; {
-    description = "The C/C++ extension adds language support for C/C++ to Visual Studio Code, including features such as IntelliSense and debugging.";
-    homepage = "https://marketplace.visualstudio.com/items?itemName=ms-vscode.cpptools";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ jraygauthier stargate01 ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/editors/vscode/extensions/cpptools/missing_elf_deps.sh b/pkgs/applications/editors/vscode/extensions/cpptools/missing_elf_deps.sh
deleted file mode 100755
index e282e126f83b..000000000000
--- a/pkgs/applications/editors/vscode/extensions/cpptools/missing_elf_deps.sh
+++ /dev/null
@@ -1,51 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -p coreutils -i bash
-
-scriptDir=$(cd "`dirname "$0"`"; pwd)
-echo "scriptDir='$scriptDir'"
-
-function get_pkg_out() {
-  local pkg="$1"
-  local suffix="${2:-}"
-  local nixExp="with (import <nixpkgs> {}); ${pkg}"
-  echo "$(nix-build -E "$nixExp" --no-out-link)${suffix}"
-}
-
-interpreter="$(get_pkg_out "stdenv.cc.libc" "/lib/ld-linux-x86-64.so.2")"
-echo "interpreter='$interpreter'"
-
-# For clangformat dep on 'libtinfo.so.5'.
-ncursesLibDir="$(get_pkg_out "ncurses5.out" "/lib")"
-echo "ncursesLibDir='$ncursesLibDir'"
-
-# For clanformat dep on 'libstdc++.so.6'.
-stdcppLibDir="$(get_pkg_out "stdenv.cc.cc.lib" "/lib")"
-echo "stdcppLibDir='$stdcppLibDir'"
-
-# For clangformat dep on 'libz.so.1'.
-zlibLibDir="$(get_pkg_out "zlib.out" "/lib")"
-echo "zlibLibDir='$zlibLibDir'"
-
-function patchelf_mono() {
-  local exe="$1"
-  patchelf --set-interpreter "$interpreter" "$exe"
-}
-
-function patchelf_clangformat() {
-  local exe="$1"
-  patchelf --set-interpreter "$interpreter" "$exe"
-  local rpath="$ncursesLibDir:$stdcppLibDir:$zlibLibDir"
-  patchelf --set-rpath "$rpath" "$exe"
-}
-
-function print_nix_version_clangtools() {
-  nixClangToolsBin="$(get_pkg_out "clang-tools" "/bin")"
-  echo "nixClangToolsBin='$nixClangToolsBin'"
-  $nixClangToolsBin/clang-format --version
-}
-
-function print_nix_version_mono() {
-  nixMonoBin="$(get_pkg_out "mono" "/bin")"
-  echo "nixMonoBin='$nixMonoBin'"
-  $nixMonoBin/mono --version
-}
diff --git a/pkgs/applications/editors/vscode/extensions/cpptools/package-activation-events.json b/pkgs/applications/editors/vscode/extensions/cpptools/package-activation-events.json
deleted file mode 100644
index c2d8a10f340a..000000000000
--- a/pkgs/applications/editors/vscode/extensions/cpptools/package-activation-events.json
+++ /dev/null
@@ -1,25 +0,0 @@
-[
-  "onLanguage:cpp",
-  "onLanguage:c",
-  "onCommand:extension.pickNativeProcess",
-  "onCommand:extension.pickRemoteNativeProcess",
-  "onCommand:C_Cpp.ConfigurationEdit",
-  "onCommand:C_Cpp.ConfigurationSelect",
-  "onCommand:C_Cpp.ConfigurationProviderSelect",
-  "onCommand:C_Cpp.SwitchHeaderSource",
-  "onCommand:C_Cpp.Navigate",
-  "onCommand:C_Cpp.GoToDeclaration",
-  "onCommand:C_Cpp.PeekDeclaration",
-  "onCommand:C_Cpp.ToggleErrorSquiggles",
-  "onCommand:C_Cpp.ToggleIncludeFallback",
-  "onCommand:C_Cpp.ToggleDimInactiveRegions",
-  "onCommand:C_Cpp.ToggleSnippets",
-  "onCommand:C_Cpp.ShowReleaseNotes",
-  "onCommand:C_Cpp.ResetDatabase",
-  "onCommand:C_Cpp.PauseParsing",
-  "onCommand:C_Cpp.ResumeParsing",
-  "onCommand:C_Cpp.ShowParsingCommands",
-  "onCommand:C_Cpp.TakeSurvey",
-  "onDebug",
-  "workspaceContains:/.vscode/c_cpp_properties.json"
-]
diff --git a/pkgs/applications/editors/vscode/extensions/cpptools/update_helper.sh b/pkgs/applications/editors/vscode/extensions/cpptools/update_helper.sh
deleted file mode 100755
index d7bd307c92a0..000000000000
--- a/pkgs/applications/editors/vscode/extensions/cpptools/update_helper.sh
+++ /dev/null
@@ -1,165 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -p coreutils -p jq -p unzip -i bash
-set -euo pipefail
-
-#
-# A little script to help maintaining this package. It will:
-#
-#  -  download the specified version of the extension to the store and print its url, packed store path and hash
-#  -  unpack the extension, bring it to the store and print its store path and hash
-#  -  fetch its runtimes dependencies from the 'package.json' file using the 'jq' utility, unpack those to the store
-#     and print its url store path and hash
-#  -  patch elf of the binaries that got a nix replacement
-#  -  bring the patched version to the store
-#  -  run their '--version' and call 'ldd'
-#  -  print the version of the runtime deps nix replacements.
-#
-# TODO: Print to a properly formated nix file all the required information to fetch everything (extension + runtime deps).
-# TODO: Print x86 and maybe darwin runtime dependencies.
-#
-
-scriptDir=$(cd "`dirname "$0"`"; pwd)
-echo "scriptDir='$scriptDir'"
-
-extPublisher="vscode"
-extName="cpptools"
-defaultExtVersion="0.16.1"
-extVersion="${1:-$defaultExtVersion}"
-
-echo
-echo "------------- Downloading extension ---------------"
-
-extZipStoreName="${extPublisher}-${extName}.zip"
-extUrl="https://ms-vscode.gallery.vsassets.io/_apis/public/gallery/publisher/ms-vscode/extension/cpptools/${extVersion}/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage"
-echo "extUrl='$extUrl'"
-storePathWithSha=$(nix-prefetch-url --name "$extZipStoreName" --print-path "$extUrl" 2> /dev/null)
-
-cpptoolsZipStorePath="$(echo "$storePathWithSha" | tail -n1)"
-cpptoolsZipSha256="$(echo "$storePathWithSha" | head -n1)"
-echo "cpptoolsZipStorePath='$cpptoolsZipStorePath'"
-echo "cpptoolsZipSha256='$cpptoolsZipSha256'"
-
-
-extStoreName="${extPublisher}-${extName}"
-
-
-function rm_tmpdir() {
-  rm -rf "$tmpDir"
-}
-function make_trapped_tmpdir() {
-  tmpDir=$(mktemp -d)
-  trap rm_tmpdir EXIT
-}
-
-echo
-echo "------------- Unpacked extension ---------------"
-
-make_trapped_tmpdir
-unzip -q -d "$tmpDir" "$cpptoolsZipStorePath"
-
-cpptoolsStorePath="$(nix add-to-store -n "$extStoreName" "$tmpDir")"
-cpptoolsSha256="$(nix hash-path --base32 --type sha512 "$cpptoolsStorePath")"
-echo "cpptoolsStorePath='$cpptoolsStorePath'"
-echo "cpptoolsSha256='$cpptoolsSha256'"
-
-rm_tmpdir
-
-storePathWithSha=$(nix-prefetch-url --print-path "file://${cpptoolsStorePath}/extension/package.json" 2> /dev/null)
-
-extPackageJSONStorePath="$(echo "$storePathWithSha" | tail -n1)"
-extPackageJSONSha256="$(echo "$storePathWithSha" | head -n1)"
-echo "extPackageJSONStorePath='$extPackageJSONStorePath'"
-echo "extPackageJSONSha256='$extPackageJSONSha256'"
-
-print_runtime_dep() {
-
-  local outName="$1"
-  local extPackageJSONStorePath="$2"
-  local depDesc="$3"
-
-  local urlRaw=$(cat "$extPackageJSONStorePath" | jq -r --arg desc "$depDesc" '.runtimeDependencies[] | select(.description == $desc) | .url')
-  local url=$(echo $urlRaw | xargs curl -Ls -o /dev/null -w %{url_effective})
-
-  local urlRawVarStr="${outName}_urlRaw='$urlRaw'"
-  local urlVarStr="${outName}_url='$url'"
-  echo "$urlRawVarStr"
-  echo "$urlVarStr"
-
-  local storePathWithSha="$(nix-prefetch-url --unpack --print-path "$url" 2> /dev/null)"
-
-  local storePath="$(echo "$storePathWithSha" | tail -n1)"
-  local sha256="$(echo "$storePathWithSha" | head -n1)"
-
-  local sha256VarStr="${outName}_sha256='$sha256'"
-  local storePathVarStr="${outName}_storePath='$storePath'"
-  echo "$sha256VarStr"
-  echo "$storePathVarStr"
-
-  eval "$urlRawVarStr"
-  eval "$urlVarStr"
-  eval "$sha256VarStr"
-  eval "$storePathVarStr"
-}
-
-echo
-echo "------------- Runtime dependencies ---------------"
-
-print_runtime_dep "langComponentBinaries" "$extPackageJSONStorePath" "C/C++ language components (Linux / x86_64)"
-print_runtime_dep "monoRuntimeBinaries" "$extPackageJSONStorePath" "Mono Runtime (Linux / x86_64)"
-print_runtime_dep "clanFormatBinaries" "$extPackageJSONStorePath" "ClangFormat (Linux / x86_64)"
-
-
-echo
-echo "------------- Runtime deps missing elf deps ---------------"
-
-source "$scriptDir/missing_elf_deps.sh"
-
-echo
-echo "------------- Runtime dep mono ---------------"
-
-make_trapped_tmpdir
-find "$monoRuntimeBinaries_storePath" -mindepth 1 -maxdepth 1 | xargs -d '\n' cp -rp -t "$tmpDir"
-chmod -R a+rwx "$tmpDir"
-
-ls -la "$tmpDir/debugAdapters"
-
-patchelf_mono "$tmpDir/debugAdapters/mono.linux-x86_64"
-
-chmod a+x "$tmpDir/debugAdapters/mono.linux-x86_64"
-ldd "$tmpDir/debugAdapters/mono.linux-x86_64"
-"$tmpDir/debugAdapters/mono.linux-x86_64" --version
-
-monoRuntimeBinariesPatched_storePath="$(nix add-to-store -n "monoRuntimeBinariesPatched" "$tmpDir")"
-echo "monoRuntimeBinariesPatched_storePath='$monoRuntimeBinariesPatched_storePath'"
-
-rm_tmpdir
-
-
-echo
-echo "------------- Runtime dep clang ---------------"
-make_trapped_tmpdir
-find "$clanFormatBinaries_storePath" -mindepth 1 -maxdepth 1 | xargs -d '\n' cp -rp -t "$tmpDir"
-chmod -R a+rwx "$tmpDir"
-
-ls -la "$tmpDir/bin"
-
-patchelf_clangformat "$tmpDir/bin/clang-format"
-
-chmod a+x "$tmpDir/bin/clang-format"
-ldd "$tmpDir/bin/clang-format"
-"$tmpDir/bin/clang-format" --version
-
-
-clanFormatBinariesPatched_storePath="$(nix add-to-store -n "clanFormatBinariesPatched" "$tmpDir")"
-echo "clanFormatBinariesPatched_storePath='$clanFormatBinariesPatched_storePath'"
-
-rm_tmpdir
-
-echo
-echo "------------- Nix mono ---------------"
-print_nix_version_clangtools
-
-echo
-echo "------------- Nix mono ---------------"
-print_nix_version_mono
-
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4c2814099bca..4384d5e0e133 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1944,7 +1944,7 @@ let
         };
       };
 
-      ms-vscode.cpptools = callPackage ./cpptools { };
+      ms-vscode.cpptools = callPackage ./ms-vscode.cpptools { };
 
       ms-vscode.cmake-tools = buildVscodeMarketplaceExtension {
         mktplcRef = {
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
new file mode 100644
index 000000000000..65f833a3fb74
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
@@ -0,0 +1,90 @@
+{ lib, vscode-utils
+, fetchurl, writeScript, runtimeShell
+, jq, clang-tools
+, gdbUseFixed ? true, gdb # The gdb default setting will be fixed to specified. Use version from `PATH` otherwise.
+, autoPatchelfHook, makeWrapper, stdenv, lttng-ust, libkrb5, zlib
+}:
+
+/*
+  Note that this version of the extension still has some nix specific issues
+  which could not be fixed merely by patching (inside a C# dll).
+
+  In particular, the debugger requires either gnome-terminal or xterm. However
+  instead of looking for the terminal executable in `PATH`, for any linux platform
+  the dll uses an hardcoded path to one of these.
+
+  So, in order for debugging to work properly, you merely need to create symlinks
+  to one of these terminals at the appropriate location.
+
+  The good news is the the utility library is open source and with some effort
+  we could build a patched version ourselves. See:
+
+  <https://github.com/Microsoft/MIEngine/blob/2885386dc7f35e0f1e44827269341e786361f28e/src/MICore/TerminalLauncher.cs#L156>
+
+  Also, the extension should eventually no longer require an external terminal. See:
+
+  <https://github.com/Microsoft/vscode-cpptools/issues/35>
+
+  Once the symbolic link temporary solution taken, everything shoud run smootly.
+*/
+
+let
+  gdbDefaultsTo = if gdbUseFixed then "${gdb}/bin/gdb" else "gdb";
+in
+vscode-utils.buildVscodeMarketplaceExtension rec {
+  mktplcRef = {
+    name = "cpptools";
+    publisher = "ms-vscode";
+    version = "1.11.0";
+    sha256 = "c0725d3914aeb2515627691727455cc27e7a75031fa02ca957be02cc210bd64d";
+    arch = "linux-x64";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    jq
+    lttng-ust
+    libkrb5
+    zlib
+    stdenv.cc.cc.lib
+  ];
+
+  postPatch = ''
+    mv ./package.json ./package_orig.json
+
+    # 1. Add activation events so that the extension is functional. This listing is empty when unpacking the extension but is filled at runtime.
+    # 2. Patch `package.json` so that nix's *gdb* is used as default value for `miDebuggerPath`.
+    cat ./package_orig.json | \
+      jq --slurpfile actEvts ${./package-activation-events.json} '(.activationEvents) = $actEvts[0]' | \
+      jq '(.contributes.debuggers[].configurationAttributes | .attach , .launch | .properties.miDebuggerPath | select(. != null) | select(.default == "/usr/bin/gdb") | .default) = "${gdbDefaultsTo}"' > \
+      ./package.json
+
+    # Prevent download/install of extensions
+    touch "./install.lock"
+
+    # Clang-format from nix package.
+    mv ./LLVM/ ./LLVM_orig
+    mkdir "./LLVM/"
+    find "${clang-tools}" -mindepth 1 -maxdepth 1 | xargs ln -s -t "./LLVM"
+
+    # Patching binaries
+    chmod +x bin/cpptools bin/cpptools-srv bin/cpptools-wordexp debugAdapters/bin/OpenDebugAD7
+    patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so.1 ./debugAdapters/bin/libcoreclrtraceptprovider.so
+  '';
+
+  postFixup = lib.optionalString gdbUseFixed ''
+    wrapProgram $out/share/vscode/extensions/ms-vscode.cpptools/debugAdapters/bin/OpenDebugAD7 --prefix PATH : ${lib.makeBinPath [ gdb ]}
+  '';
+
+  meta = with lib; {
+    description = "The C/C++ extension adds language support for C/C++ to Visual Studio Code, including features such as IntelliSense and debugging.";
+    homepage = "https://marketplace.visualstudio.com/items?itemName=ms-vscode.cpptools";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ jraygauthier stargate01 ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/missing_elf_deps.sh b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/missing_elf_deps.sh
new file mode 100755
index 000000000000..e282e126f83b
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/missing_elf_deps.sh
@@ -0,0 +1,51 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -p coreutils -i bash
+
+scriptDir=$(cd "`dirname "$0"`"; pwd)
+echo "scriptDir='$scriptDir'"
+
+function get_pkg_out() {
+  local pkg="$1"
+  local suffix="${2:-}"
+  local nixExp="with (import <nixpkgs> {}); ${pkg}"
+  echo "$(nix-build -E "$nixExp" --no-out-link)${suffix}"
+}
+
+interpreter="$(get_pkg_out "stdenv.cc.libc" "/lib/ld-linux-x86-64.so.2")"
+echo "interpreter='$interpreter'"
+
+# For clangformat dep on 'libtinfo.so.5'.
+ncursesLibDir="$(get_pkg_out "ncurses5.out" "/lib")"
+echo "ncursesLibDir='$ncursesLibDir'"
+
+# For clanformat dep on 'libstdc++.so.6'.
+stdcppLibDir="$(get_pkg_out "stdenv.cc.cc.lib" "/lib")"
+echo "stdcppLibDir='$stdcppLibDir'"
+
+# For clangformat dep on 'libz.so.1'.
+zlibLibDir="$(get_pkg_out "zlib.out" "/lib")"
+echo "zlibLibDir='$zlibLibDir'"
+
+function patchelf_mono() {
+  local exe="$1"
+  patchelf --set-interpreter "$interpreter" "$exe"
+}
+
+function patchelf_clangformat() {
+  local exe="$1"
+  patchelf --set-interpreter "$interpreter" "$exe"
+  local rpath="$ncursesLibDir:$stdcppLibDir:$zlibLibDir"
+  patchelf --set-rpath "$rpath" "$exe"
+}
+
+function print_nix_version_clangtools() {
+  nixClangToolsBin="$(get_pkg_out "clang-tools" "/bin")"
+  echo "nixClangToolsBin='$nixClangToolsBin'"
+  $nixClangToolsBin/clang-format --version
+}
+
+function print_nix_version_mono() {
+  nixMonoBin="$(get_pkg_out "mono" "/bin")"
+  echo "nixMonoBin='$nixMonoBin'"
+  $nixMonoBin/mono --version
+}
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/package-activation-events.json b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/package-activation-events.json
new file mode 100644
index 000000000000..c2d8a10f340a
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/package-activation-events.json
@@ -0,0 +1,25 @@
+[
+  "onLanguage:cpp",
+  "onLanguage:c",
+  "onCommand:extension.pickNativeProcess",
+  "onCommand:extension.pickRemoteNativeProcess",
+  "onCommand:C_Cpp.ConfigurationEdit",
+  "onCommand:C_Cpp.ConfigurationSelect",
+  "onCommand:C_Cpp.ConfigurationProviderSelect",
+  "onCommand:C_Cpp.SwitchHeaderSource",
+  "onCommand:C_Cpp.Navigate",
+  "onCommand:C_Cpp.GoToDeclaration",
+  "onCommand:C_Cpp.PeekDeclaration",
+  "onCommand:C_Cpp.ToggleErrorSquiggles",
+  "onCommand:C_Cpp.ToggleIncludeFallback",
+  "onCommand:C_Cpp.ToggleDimInactiveRegions",
+  "onCommand:C_Cpp.ToggleSnippets",
+  "onCommand:C_Cpp.ShowReleaseNotes",
+  "onCommand:C_Cpp.ResetDatabase",
+  "onCommand:C_Cpp.PauseParsing",
+  "onCommand:C_Cpp.ResumeParsing",
+  "onCommand:C_Cpp.ShowParsingCommands",
+  "onCommand:C_Cpp.TakeSurvey",
+  "onDebug",
+  "workspaceContains:/.vscode/c_cpp_properties.json"
+]
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/update_helper.sh b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/update_helper.sh
new file mode 100755
index 000000000000..d7bd307c92a0
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/update_helper.sh
@@ -0,0 +1,165 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -p coreutils -p jq -p unzip -i bash
+set -euo pipefail
+
+#
+# A little script to help maintaining this package. It will:
+#
+#  -  download the specified version of the extension to the store and print its url, packed store path and hash
+#  -  unpack the extension, bring it to the store and print its store path and hash
+#  -  fetch its runtimes dependencies from the 'package.json' file using the 'jq' utility, unpack those to the store
+#     and print its url store path and hash
+#  -  patch elf of the binaries that got a nix replacement
+#  -  bring the patched version to the store
+#  -  run their '--version' and call 'ldd'
+#  -  print the version of the runtime deps nix replacements.
+#
+# TODO: Print to a properly formated nix file all the required information to fetch everything (extension + runtime deps).
+# TODO: Print x86 and maybe darwin runtime dependencies.
+#
+
+scriptDir=$(cd "`dirname "$0"`"; pwd)
+echo "scriptDir='$scriptDir'"
+
+extPublisher="vscode"
+extName="cpptools"
+defaultExtVersion="0.16.1"
+extVersion="${1:-$defaultExtVersion}"
+
+echo
+echo "------------- Downloading extension ---------------"
+
+extZipStoreName="${extPublisher}-${extName}.zip"
+extUrl="https://ms-vscode.gallery.vsassets.io/_apis/public/gallery/publisher/ms-vscode/extension/cpptools/${extVersion}/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage"
+echo "extUrl='$extUrl'"
+storePathWithSha=$(nix-prefetch-url --name "$extZipStoreName" --print-path "$extUrl" 2> /dev/null)
+
+cpptoolsZipStorePath="$(echo "$storePathWithSha" | tail -n1)"
+cpptoolsZipSha256="$(echo "$storePathWithSha" | head -n1)"
+echo "cpptoolsZipStorePath='$cpptoolsZipStorePath'"
+echo "cpptoolsZipSha256='$cpptoolsZipSha256'"
+
+
+extStoreName="${extPublisher}-${extName}"
+
+
+function rm_tmpdir() {
+  rm -rf "$tmpDir"
+}
+function make_trapped_tmpdir() {
+  tmpDir=$(mktemp -d)
+  trap rm_tmpdir EXIT
+}
+
+echo
+echo "------------- Unpacked extension ---------------"
+
+make_trapped_tmpdir
+unzip -q -d "$tmpDir" "$cpptoolsZipStorePath"
+
+cpptoolsStorePath="$(nix add-to-store -n "$extStoreName" "$tmpDir")"
+cpptoolsSha256="$(nix hash-path --base32 --type sha512 "$cpptoolsStorePath")"
+echo "cpptoolsStorePath='$cpptoolsStorePath'"
+echo "cpptoolsSha256='$cpptoolsSha256'"
+
+rm_tmpdir
+
+storePathWithSha=$(nix-prefetch-url --print-path "file://${cpptoolsStorePath}/extension/package.json" 2> /dev/null)
+
+extPackageJSONStorePath="$(echo "$storePathWithSha" | tail -n1)"
+extPackageJSONSha256="$(echo "$storePathWithSha" | head -n1)"
+echo "extPackageJSONStorePath='$extPackageJSONStorePath'"
+echo "extPackageJSONSha256='$extPackageJSONSha256'"
+
+print_runtime_dep() {
+
+  local outName="$1"
+  local extPackageJSONStorePath="$2"
+  local depDesc="$3"
+
+  local urlRaw=$(cat "$extPackageJSONStorePath" | jq -r --arg desc "$depDesc" '.runtimeDependencies[] | select(.description == $desc) | .url')
+  local url=$(echo $urlRaw | xargs curl -Ls -o /dev/null -w %{url_effective})
+
+  local urlRawVarStr="${outName}_urlRaw='$urlRaw'"
+  local urlVarStr="${outName}_url='$url'"
+  echo "$urlRawVarStr"
+  echo "$urlVarStr"
+
+  local storePathWithSha="$(nix-prefetch-url --unpack --print-path "$url" 2> /dev/null)"
+
+  local storePath="$(echo "$storePathWithSha" | tail -n1)"
+  local sha256="$(echo "$storePathWithSha" | head -n1)"
+
+  local sha256VarStr="${outName}_sha256='$sha256'"
+  local storePathVarStr="${outName}_storePath='$storePath'"
+  echo "$sha256VarStr"
+  echo "$storePathVarStr"
+
+  eval "$urlRawVarStr"
+  eval "$urlVarStr"
+  eval "$sha256VarStr"
+  eval "$storePathVarStr"
+}
+
+echo
+echo "------------- Runtime dependencies ---------------"
+
+print_runtime_dep "langComponentBinaries" "$extPackageJSONStorePath" "C/C++ language components (Linux / x86_64)"
+print_runtime_dep "monoRuntimeBinaries" "$extPackageJSONStorePath" "Mono Runtime (Linux / x86_64)"
+print_runtime_dep "clanFormatBinaries" "$extPackageJSONStorePath" "ClangFormat (Linux / x86_64)"
+
+
+echo
+echo "------------- Runtime deps missing elf deps ---------------"
+
+source "$scriptDir/missing_elf_deps.sh"
+
+echo
+echo "------------- Runtime dep mono ---------------"
+
+make_trapped_tmpdir
+find "$monoRuntimeBinaries_storePath" -mindepth 1 -maxdepth 1 | xargs -d '\n' cp -rp -t "$tmpDir"
+chmod -R a+rwx "$tmpDir"
+
+ls -la "$tmpDir/debugAdapters"
+
+patchelf_mono "$tmpDir/debugAdapters/mono.linux-x86_64"
+
+chmod a+x "$tmpDir/debugAdapters/mono.linux-x86_64"
+ldd "$tmpDir/debugAdapters/mono.linux-x86_64"
+"$tmpDir/debugAdapters/mono.linux-x86_64" --version
+
+monoRuntimeBinariesPatched_storePath="$(nix add-to-store -n "monoRuntimeBinariesPatched" "$tmpDir")"
+echo "monoRuntimeBinariesPatched_storePath='$monoRuntimeBinariesPatched_storePath'"
+
+rm_tmpdir
+
+
+echo
+echo "------------- Runtime dep clang ---------------"
+make_trapped_tmpdir
+find "$clanFormatBinaries_storePath" -mindepth 1 -maxdepth 1 | xargs -d '\n' cp -rp -t "$tmpDir"
+chmod -R a+rwx "$tmpDir"
+
+ls -la "$tmpDir/bin"
+
+patchelf_clangformat "$tmpDir/bin/clang-format"
+
+chmod a+x "$tmpDir/bin/clang-format"
+ldd "$tmpDir/bin/clang-format"
+"$tmpDir/bin/clang-format" --version
+
+
+clanFormatBinariesPatched_storePath="$(nix add-to-store -n "clanFormatBinariesPatched" "$tmpDir")"
+echo "clanFormatBinariesPatched_storePath='$clanFormatBinariesPatched_storePath'"
+
+rm_tmpdir
+
+echo
+echo "------------- Nix mono ---------------"
+print_nix_version_clangtools
+
+echo
+echo "------------- Nix mono ---------------"
+print_nix_version_mono
+
