From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chromium: build with upstream llvm
Date: Mon, 26 Oct 2020 19:32:09 +0000
Message-ID: <101786.patch.1beefa32e7cf@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786/commits/1beefa32e7cf2a54ac330a8a639ad932c15397de
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/default.nix  | 13 +++++---
 .../networking/browsers/chromium/update.py    | 18 +++++++++++
 .../browsers/chromium/upstream-info.json      | 24 ++++++++++++++
 .../compilers/llvm/11/clang/default.nix       | 25 ++++++++++-----
 .../compilers/llvm/11/compiler-rt.nix         |  9 +++++-
 .../development/compilers/llvm/11/default.nix | 32 +++++++++++++------
 pkgs/development/compilers/llvm/11/lld.nix    |  8 +++++
 pkgs/development/compilers/llvm/11/llvm.nix   | 26 ++++++++++-----
 8 files changed, 125 insertions(+), 30 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 0f64b859579d..c240927e0cd3 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -22,15 +22,20 @@
 }:
 
 let
-  llvmPackages = llvmPackages_11;
+  upstream-info = (lib.importJSON ./upstream-info.json).${channel};
+
+  llvmPackages = llvmPackages_11.override {
+    buildLlvmTools = llvmPackages.tools;
+    targetLlvmLibraries = llvmPackages.libraries;
+    buildOverride = upstream-info.deps.clang;
+  };
+
   stdenv = llvmPackages.stdenv;
 
   callPackage = newScope chromium;
 
   chromium = rec {
-    inherit stdenv llvmPackages;
-
-    upstream-info = (lib.importJSON ./upstream-info.json).${channel};
+    inherit upstream-info stdenv llvmPackages;
 
     mkChromiumDerivation = callPackage ./common.nix ({
       inherit channel gnome gnomeSupport gnomeKeyringSupport proprietaryCodecs
diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
index 8363a7641e24..506d13c43c9e 100755
--- a/pkgs/applications/networking/browsers/chromium/update.py
+++ b/pkgs/applications/networking/browsers/chromium/update.py
@@ -40,11 +40,29 @@ def get_file_revision(revision, file_path):
         return http_response.read()
 
 def get_channel_dependencies(channel):
+    clang_script = get_file_revision(channel['version'], 'tools/clang/scripts/update.py')
+    clang_commit_pattern = b"CLANG_REVISION = '.+([0-9a-f]{8})'"
+    clang_release_pattern = b"RELEASE_VERSION = '(\d+\.?\d+\.?\d+)'"
+    clang_commit = re.search(clang_commit_pattern, clang_script).group(1).decode()
+    clang_release = re.search(clang_release_pattern, clang_script).group(1).decode()
+    clang_github_owner = 'llvm'
+    clang_github_repo = 'llvm-project'
+    clang = nix_prefetch_git(f'https://github.com/{clang_github_owner}/{clang_github_repo}.git', clang_commit)
+
     deps = get_file_revision(channel['version'], 'DEPS')
     gn_pattern = b"'gn_version': 'git_revision:([0-9a-f]{40})'"
     gn_commit = re.search(gn_pattern, deps).group(1).decode()
     gn = nix_prefetch_git('https://gn.googlesource.com/gn', gn_commit)
+
     return {
+        'clang': {
+            'version': datetime.fromisoformat(clang['date']).date().isoformat(),
+            'release': clang_release,
+            'owner': clang_github_owner,
+            'repo': clang_github_repo,
+            'rev': clang['rev'],
+            'sha256': clang['sha256']
+        },
         'gn': {
             'version': datetime.fromisoformat(gn['date']).date().isoformat(),
             'url': gn['url'],
diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.json b/pkgs/applications/networking/browsers/chromium/upstream-info.json
index b8c8c6f6ac59..0a2a43e78eb2 100644
--- a/pkgs/applications/networking/browsers/chromium/upstream-info.json
+++ b/pkgs/applications/networking/browsers/chromium/upstream-info.json
@@ -8,6 +8,14 @@
       "sha256": "0ifxvii6fzx5aq1wlksz49qrljvv58779y472mlf5y0vxjk5knkd"
     },
     "deps": {
+      "clang": {
+        "version": "2020-08-18",
+        "release": "12.0.0",
+        "owner": "llvm",
+        "repo": "llvm-project",
+        "rev": "a1caa302970de86b15d360212b526be8f1d59641",
+        "sha256": "1j3z3ra9dp5jlfdfncq6y279dkb68xfr5mf5286db69i57zfdxjc"
+      },
       "gn": {
         "version": "2020-08-07",
         "url": "https://gn.googlesource.com/gn",
@@ -25,6 +33,14 @@
       "sha256": "1lajj3jizfrf8zzq39714g7w6n7b1758542x6927i9s0d4y1qirx"
     },
     "deps": {
+      "clang": {
+        "version": "2020-09-05",
+        "release": "12.0.0",
+        "owner": "llvm",
+        "repo": "llvm-project",
+        "rev": "d0abc757495349fd053beeaea81cd954c2e457e7",
+        "sha256": "0w2y8xxhpsnfm3wpnrky5hfnnjxmzxq88gkmr6wgnpbssl8z0q0g"
+      },
       "gn": {
         "version": "2020-09-09",
         "url": "https://gn.googlesource.com/gn",
@@ -42,6 +58,14 @@
       "sha256": "10mzlb5qqm2qz8s7f15hyjnpl7sbx0j1d6sr3gpm60icymdhqps3"
     },
     "deps": {
+      "clang": {
+        "version": "2020-09-12",
+        "release": "12.0.0",
+        "owner": "llvm",
+        "repo": "llvm-project",
+        "rev": "f086e85eea94a51eb42115496ac5d24f07bc8791",
+        "sha256": "0s6k2x0knkx3r28pkzz2b3l4ixgxlckl08b7lhqq242hicp83jdb"
+      },
       "gn": {
         "version": "2020-10-21",
         "url": "https://gn.googlesource.com/gn",
diff --git a/pkgs/development/compilers/llvm/11/clang/default.nix b/pkgs/development/compilers/llvm/11/clang/default.nix
index 2de5f65b4a13..88876adbf671 100644
--- a/pkgs/development/compilers/llvm/11/clang/default.nix
+++ b/pkgs/development/compilers/llvm/11/clang/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetch, cmake, libxml2, llvm, version, clang-tools-extra_src, python3, lld
+{ stdenv, fetch, cmake, libxml2, llvm, version, buildOverride
+, clang-tools-extra_src, python3, lld
 , fixDarwinDylibNames
 , enableManpages ? false
 }:
@@ -11,13 +12,21 @@ let
     src = fetch "clang" "02ajkij85966vd150iy246mv16dsaph1kfi0y8wnncp8w6nar5hg";
     inherit clang-tools-extra_src;
 
-    unpackPhase = ''
-      unpackFile $src
-      mv clang-${version}* clang
-      sourceRoot=$PWD/clang
-      unpackFile ${clang-tools-extra_src}
-      mv clang-tools-extra-* $sourceRoot/tools/extra
-    '';
+    unpackPhase =
+      if buildOverride == null then ''
+        unpackFile $src
+        mv clang-${version}* clang
+        sourceRoot=$PWD/clang
+        unpackFile ${clang-tools-extra_src}
+        mv clang-tools-extra-* $sourceRoot/tools/extra
+      ''
+      else ''
+        sourceRoot=$PWD/clang
+        mkdir -p $sourceRoot/tools
+        cp -r $src/clang .
+        cp -r $src/clang-tools-extra $sourceRoot/tools/extra
+        chmod -R u+w .
+      '';
 
     nativeBuildInputs = [ cmake python3 lld ]
       ++ stdenv.lib.optional enableManpages python3.pkgs.sphinx
diff --git a/pkgs/development/compilers/llvm/11/compiler-rt.nix b/pkgs/development/compilers/llvm/11/compiler-rt.nix
index b8a5fcd5661c..0ca76fab8c48 100644
--- a/pkgs/development/compilers/llvm/11/compiler-rt.nix
+++ b/pkgs/development/compilers/llvm/11/compiler-rt.nix
@@ -1,4 +1,4 @@
-{ stdenv, version, fetch, cmake, python3, llvm, libcxxabi }:
+{ stdenv, version, buildOverride, fetch, cmake, python3, llvm, libcxxabi }:
 
 let
 
@@ -13,6 +13,13 @@ stdenv.mkDerivation rec {
   inherit version;
   src = fetch pname "0d5j5l8phwqjjscmk8rmqn0i2i0abl537gdbkagl8fjpzy1gyjip";
 
+  unpackPhase =
+    if buildOverride == null then null
+    else ''
+      cp -r $src/compiler-rt/. .
+      chmod -R u+w .
+    '';
+
   nativeBuildInputs = [ cmake python3 llvm ];
   buildInputs = stdenv.lib.optional stdenv.hostPlatform.isDarwin libcxxabi;
 
diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
index e6765ec68990..55c737db8fed 100644
--- a/pkgs/development/compilers/llvm/11/default.nix
+++ b/pkgs/development/compilers/llvm/11/default.nix
@@ -1,24 +1,38 @@
 { lowPrio, newScope, pkgs, stdenv, cmake, gccForLibs
-, libxml2, python3, isl, fetchurl, overrideCC, wrapCCWith, wrapBintoolsWith
+, libxml2, python3, isl, fetchurl, fetchFromGitHub
+, overrideCC, wrapCCWith, wrapBintoolsWith
 , buildPackages
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
+, buildOverride ? null
 }:
 
 let
-  release_version = "11.0.0";
-  version = release_version; # differentiating these (variables) is important for RCs
+  release_version =
+    if buildOverride == null then "11.0.0"
+    else buildOverride.release;
+  # differentiating these (variables) is important for RCs
+  version =
+    if buildOverride == null then release_version
+    else "unstable-${buildOverride.version}";
   targetConfig = stdenv.targetPlatform.config;
 
-  fetch = name: sha256: fetchurl {
-    url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-${release_version}/${name}-${version}.src.tar.xz";
-    inherit sha256;
-  };
+  fetch =
+    if buildOverride == null
+    then
+      name: sha256: fetchurl {
+        url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-${release_version}/${name}-${version}.src.tar.xz";
+        inherit sha256;
+      }
+    else
+      _: _: fetchFromGitHub {
+        inherit (buildOverride) owner repo rev sha256;
+      };
 
   clang-tools-extra_src = fetch "clang-tools-extra" "02bcwwn54661madhq4nxc069s7p7pj5gpqi8ww50w3anbpviilzy";
 
   tools = stdenv.lib.makeExtensible (tools: let
-    callPackage = newScope (tools // { inherit stdenv cmake libxml2 python3 isl release_version version fetch; });
+    callPackage = newScope (tools // { inherit stdenv cmake libxml2 python3 isl release_version version buildOverride fetch; });
     mkExtraBuildCommands = cc: ''
       rsrc="$out/resource-root"
       mkdir "$rsrc"
@@ -162,7 +176,7 @@ let
   });
 
   libraries = stdenv.lib.makeExtensible (libraries: let
-    callPackage = newScope (libraries // buildLlvmTools // { inherit stdenv cmake libxml2 python3 isl release_version version fetch; });
+    callPackage = newScope (libraries // buildLlvmTools // { inherit stdenv cmake libxml2 python3 isl release_version version buildOverride fetch; });
   in {
 
     compiler-rt = callPackage ./compiler-rt.nix ({} //
diff --git a/pkgs/development/compilers/llvm/11/lld.nix b/pkgs/development/compilers/llvm/11/lld.nix
index 20eb87c548f6..867e11e41f7a 100644
--- a/pkgs/development/compilers/llvm/11/lld.nix
+++ b/pkgs/development/compilers/llvm/11/lld.nix
@@ -4,6 +4,7 @@
 , libxml2
 , llvm
 , version
+, buildOverride
 }:
 
 stdenv.mkDerivation rec {
@@ -12,6 +13,13 @@ stdenv.mkDerivation rec {
 
   src = fetch pname "077xyh7sij6mhp4dc4kdcmp9whrpz332fa12rwxnzp3wgd5bxrzg";
 
+  unpackPhase =
+    if buildOverride == null then null
+    else ''
+      cp -r $src/lld/. .
+      chmod -R u+w .
+    '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ llvm libxml2 ];
 
diff --git a/pkgs/development/compilers/llvm/11/llvm.nix b/pkgs/development/compilers/llvm/11/llvm.nix
index c2b70a149bf5..9fb39c38961e 100644
--- a/pkgs/development/compilers/llvm/11/llvm.nix
+++ b/pkgs/development/compilers/llvm/11/llvm.nix
@@ -9,6 +9,7 @@
 , ncurses
 , version
 , release_version
+, buildOverride
 , zlib
 , buildPackages
 , debugVersion ? false
@@ -35,14 +36,23 @@ in stdenv.mkDerivation (rec {
   src = fetch pname "0s94lwil98w7zb7cjrbnxli0z7gklb312pkw74xs1d6zk346hgwi";
   polly_src = fetch "polly" "0h442ivcslr3dv3q3g1nw5avh77f8cxsp6zild1hgspj266xpynw";
 
-  unpackPhase = ''
-    unpackFile $src
-    mv llvm-${version}* llvm
-    sourceRoot=$PWD/llvm
-  '' + optionalString enablePolly ''
-    unpackFile $polly_src
-    mv polly-* $sourceRoot/tools/polly
-  '';
+  unpackPhase =
+    if buildOverride == null then ''
+      unpackFile $src
+      mv llvm-${version}* llvm
+      sourceRoot=$PWD/llvm
+    '' + optionalString enablePolly ''
+      unpackFile $polly_src
+      mv polly-* $sourceRoot/tools/polly
+    ''
+    else ''
+      cp -r $src/. .
+      chmod -R u+w .
+      sourceRoot=$PWD/llvm
+    '' + optionalString enablePolly ''
+      cp -r $src/polly $sourceRoot/tools
+      chmod -R u+w $sourceRoot/tools
+    '';
 
   outputs = [ "out" "python" ]
     ++ optional enableSharedLibraries "lib";
