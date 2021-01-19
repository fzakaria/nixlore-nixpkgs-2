From: "Monson Shao" <holymonson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.ps: update to newer unstuck version
Date: Tue, 19 Jan 2021 18:59:22 +0000
Message-ID: <110001.patch.22ee32a39acb@nixpkgs.nixlore.dev>
In-Reply-To: <110001@nixpkgs.nixlore.dev>
References: <110001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110001/commits/22ee32a39acbf0211740c156b80d7b3ec1641219
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin.ps is stuck at adv_cmds-158 unnecessarily. It should update with newest adv_cmds.
---
 .../apple-source-releases/adv_cmds/boot.nix   |  4 ---
 .../adv_cmds/default.nix                      | 25 +++++++++++++++++--
 .../darwin/apple-source-releases/default.nix  |  2 +-
 pkgs/top-level/darwin-packages.nix            |  2 ++
 4 files changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/boot.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/boot.nix
index 4f719ef84634..78a5d4baff5e 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/boot.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/boot.nix
@@ -60,8 +60,6 @@ in appleDerivation {
     runHook preBuild
 
     bsdmake -C usr-share-locale.tproj
-
-    clang ${recentAdvCmds}/ps/*.c -o ps
   '';
 
   installPhase = ''
@@ -73,13 +71,11 @@ in appleDerivation {
     # install -m 0755 mklocale.tproj/mklocale $locale/bin
 
     install -d 0755 $ps/bin
-    install ps $ps/bin/ps
     touch "$out"
   '';
 
   outputs = [
     "out"
-    "ps"
     "locale"
   ];
   setOutputFlags = false;
diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix
index 614bdf570f3f..30d0b3a876ed 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix
@@ -1,6 +1,27 @@
-{ lib, stdenv, appleDerivation, xcbuild, ncurses, libutil }:
+{ lib, stdenv, appleDerivation, xcbuild, ncurses, libutil
 
-appleDerivation {
+# loop depends ps -> adv_cmds -> xcbuild -> cmake -> ps, we need a standalone ps to break the chain.
+, psOnly ? false
+}:
+
+if psOnly
+then appleDerivation {
+  setOutputFlags = false;
+  outputs = [ "out" "ps" ];
+
+  buildPhase = ''
+    cd ps
+
+    cc -Os -Wno-#warnings *.c -o ps
+  '';
+
+  installPhase = ''
+    install -D ps -t $ps/bin
+
+    touch $out
+  '';
+}
+else appleDerivation {
   # We can't just run the root build, because https://github.com/facebook/xcbuild/issues/264
 
   patchPhase = ''
diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 12176fd526c8..d21aefbd8298 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -193,7 +193,7 @@ let
   adv_cmds-boot = applePackage "adv_cmds/boot.nix" "osx-10.5.8" "102ssayxbg9wb35mdmhswbnw0bg7js3pfd8fcbic83c5q3bqa6c6" {};
 
   packages = {
-    inherit (adv_cmds-boot) ps locale;
+    inherit (adv_cmds-boot) locale;
     architecture    = applePackage "architecture"      "osx-10.11.6"     "1pbpjcd7is69hn8y29i98ci0byik826if8gnp824ha92h90w0fq3" {};
     bootstrap_cmds  = applePackage "bootstrap_cmds"    "dev-tools-7.0"   "1v5dv2q3af1xwj5kz0a5g54fd5dm6j4c9dd2g66n4kc44ixyrhp3" {};
     bsdmake         = applePackage "bsdmake"           "dev-tools-3.2.6" "11a9kkhz5bfgi1i8kpdkis78lhc6b5vxmhd598fcdgra1jw4iac2" {};
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 6fafe09438cd..0e6669b21c83 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -47,6 +47,8 @@ in
 
   print-reexports = callPackage ../os-specific/darwin/apple-sdk/print-reexports { };
 
+  inherit (darwin.adv_cmds.override { psOnly = true; }) ps;
+
   maloader = callPackage ../os-specific/darwin/maloader {
     inherit (darwin) opencflite;
   };
