From: "Michael Vogel" <michael.vogel@cts.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] init patchDylib
Date: Fri, 21 Jul 2023 10:24:57 +0000
Message-ID: <244648.patch.6992b8b8daa2@nixpkgs.nixlore.dev>
In-Reply-To: <244648@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648/commits/6992b8b8daa228469ea0a806d7b03d770ccf54c8
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helps with patching shared libraries on mac.
The equivalent of patchelf for linux
---
 pkgs/build-support/setup-hooks/patch-dylib.sh | 55 +++++++++++++++++++
 .../unixODBCDrivers/msodbc/darwin.nix         | 30 ++++++++--
 pkgs/top-level/all-packages.nix               |  6 ++
 3 files changed, 86 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/build-support/setup-hooks/patch-dylib.sh

diff --git a/pkgs/build-support/setup-hooks/patch-dylib.sh b/pkgs/build-support/setup-hooks/patch-dylib.sh
new file mode 100644
index 000000000000..41b2bc9ad7da
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/patch-dylib.sh
@@ -0,0 +1,55 @@
+# The equivalent of patchelf but for .dylib / mach-o / shared libraries on macOS
+#
+# Patches the paths to shared library dependencies to use libs in the nix store.
+# The script is not magical and expects the caller to provide a list of paths
+# where library dependencies can be found.
+#
+# For example if a.dylib depended on /usr/lib/b.dylib, there's a chance the latter
+# does not actually exist and can be found somewhere in /nix/store/XXX-libb/lib/b.dylib.
+#
+# Dependencies:
+#  - ripgrep
+#  - sed (probably in the gnused package)
+#
+# Arguments:
+#  1. targetLib: path to a shared library that has to be patched
+#  2. libraryPaths: <colon> (:) separated list of paths
+function patchDylib(){
+  local targetLib="$1"
+  local libraryPaths="$2"
+
+  # Make the shared paths absolute
+  install_name_tool -id $targetLib $targetLib
+  # Get all dependent shared libs
+  libs="$(otool -L $targetLib \
+          | rg -N '^\s+(?P<lib>.+)\s\(.+\)' -r '$lib' \
+          | rg --invert-match '^(/nix/store|/System)'
+        )"
+
+  for libDep in $libs ; do
+    # Get the name of a lib dependency from an absolute path like /usr/lib/abc.dylib
+    libName=$(echo "$libDep" | rg '/.+/(?P<lib>.+)$' --replace '$lib')
+    libInNix=$(findFile $libName "$libraryPaths")
+    if [[ -n "$libInNix" ]]
+    then
+      echo "Changing dep from '$libDep' to '$libInNix'"
+      install_name_tool -change "$libDep" "$libInNix" $targetLib
+    fi
+  done
+
+}
+
+# Finds a file in given list directories
+function findFile(){
+  local file="$1"
+  local paths="$(echo "$2" | sed -e "s/:/\n/g")"
+  for path in $paths
+  do
+    if [[ -e "$path/$file" ]]
+    then
+      echo "$path/$file"
+      break
+    fi
+  done
+}
+
diff --git a/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix b/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
index b402e9e450d4..96be3e1e0295 100644
--- a/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
@@ -1,30 +1,50 @@
 {
+  darwin,
   fetchurl,
   lib,
+  libcxx,
+  patchDylib,
+  ripgrep,
   stdenv,
+  unixODBC,
 }:
 let
   currentSystem = stdenv.hostPlatform.system;
   specs = {
     x86_64-darwin = {
-      url = "https://download.microsoft.com/download/1/9/A/19AF548A-6DD3-4B48-88DC-724E9ABCEB9A/msodbcsql17-17.9.1.1-amd64.tar.gz";
-      sha256 = "14qdcgl40h8ah6qhwzpbddpcy9f3jsl4m5pd0y3frgkz31ddgab2";
+      url = "https://download.microsoft.com/download/1/9/A/19AF548A-6DD3-4B48-88DC-724E9ABCEB9A/msodbcsql17-17.10.4.1-amd64.tar.gz";
+      sha256 = "ca5f1898e8e16ab2627b80380fd81ab33858f2f94a72ccdbe11e111547de8b82";
     };
     aarch64-darwin = {
-      url = "https://download.microsoft.com/download/1/9/A/19AF548A-6DD3-4B48-88DC-724E9ABCEB9A/msodbcsql17-17.9.1.1-arm64.tar.gz";
-      sha256 = "1bmyyv25zrvhszm7fd37w5ys9aqgmvlb12vngnp3cq16xyz3z4x7";
+      url = "https://download.microsoft.com/download/1/9/A/19AF548A-6DD3-4B48-88DC-724E9ABCEB9A/msodbcsql17-17.10.4.1-arm64.tar.gz";
+      sha256 = "0922c5cbeecde780193d35c60957af66f79046d1fb2355c7a96ef081ae985f64";
     };
   };
   spec = specs.${currentSystem} or (throw "Unsupported darwin platform");
 in stdenv.mkDerivation {
   pname = "msodbc17";
-  version = "17.9.1.1";
+  version = "17.10.4.1";
   src = fetchurl spec;
+  buildInputs = [ unixODBC ];
+  nativeBuildInputs = [ patchDylib ];
   installPhase = ''
     mkdir $out
     cp -r . $out
+    # TODO: Move it to /etc
     rm $out/odbcinst.ini
   '';
+  fixupPhase = ''
+    runHook preFixup
+
+
+    patchDylib "$(ls -1 $out/lib/*.dylib)" "${lib.strings.makeLibraryPath [
+        darwin.libiconv
+        libcxx
+        unixODBC
+      ]}"
+
+    runHook postFixup
+  '';
 
   meta = with lib;{
     description = "ODBC Driver for Microsoft(R) SQL Server(R) 17";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eed03af992c0..87adc1d88bc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19408,6 +19408,12 @@ with pkgs;
 
   parse-cli-bin = callPackage ../development/tools/parse-cli-bin { };
 
+  patchDylib = makeSetupHook {
+    name = "patch-dylib";
+    propagatedBuildInputs = [ ripgrep gnused ];
+    meta.platforms = lib.platforms.darwin;
+  } ../build-support/setup-hooks/patch-dylib.sh;
+
   patchelf = if with stdenv.buildPlatform; isAarch64 && isMusl then
     patchelf_0_13
   else
