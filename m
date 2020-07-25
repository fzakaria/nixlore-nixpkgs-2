From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.idea-ultimate: add zlib fhs
Date: Sat, 25 Jul 2020 17:01:53 +0000
Message-ID: <93832.patch.869676e3c99d@nixpkgs.nixlore.dev>
In-Reply-To: <93832@nixpkgs.nixlore.dev>
References: <93832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93832/commits/869676e3c99d2dbc7b6ab08ec6770bf242b3ac66
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/common.nix  | 13 ++++++++++++-
 pkgs/applications/editors/jetbrains/default.nix |  5 +++--
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
index 62f1178866ce..2a84577a1440 100644
--- a/pkgs/applications/editors/jetbrains/common.nix
+++ b/pkgs/applications/editors/jetbrains/common.nix
@@ -1,9 +1,10 @@
 { stdenv, lib, makeDesktopItem, makeWrapper, patchelf, writeText
 , coreutils, gnugrep, which, git, unzip, libsecret, libnotify
 , vmopts ? null
+, buildFHSUserEnv
 }:
 
-{ name, product, version, src, wmClass, jdk, meta }:
+{ name, product, version, src, wmClass, jdk, meta, fhs ? null }:
 
 with lib;
 
@@ -15,6 +16,12 @@ let loName = toLower product;
                    then ""
                    else "64" )
                + ".vmoptions";
+
+    wrap = lib.optionalString (fhs != null) (buildFHSUserEnv {
+      name = "${loName}-fhs";
+      targetPkgs = pkgs: fhs;
+      runScript = ''/bin/sh'';
+    });
 in
 
 with stdenv; lib.makeOverridable mkDerivation rec {
@@ -83,6 +90,10 @@ with stdenv; lib.makeOverridable mkDerivation rec {
       --set JAVA_HOME "$jdk" \
       --set ${hiName}_VM_OPTIONS ${vmoptsFile}
 
+    ${
+      lib.optionalString (wrap != "") "mv $out/bin/${execName} $out/libexec/_${execName} && makeWrapper ${wrap}/bin/${loName}-fhs $out/bin/${execName} --add-flags $out/libexec/_${execName}"
+    }
+
     ln -s "$item/share/applications" $out/share
   '';
 
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index c2415cf4f21b..c4d7e8b2a47b 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -121,9 +121,9 @@ let
       '';
     });
 
-  buildIdea = { name, version, src, license, description, wmClass, ... }:
+  buildIdea = { name, version, src, license, description, wmClass, fhs ? null, ... }:
     (mkJetBrainsProduct {
-      inherit name version src wmClass jdk;
+      inherit name version src wmClass jdk fhs;
       product = "IDEA";
       meta = with lib; {
         homepage = "https://www.jetbrains.com/idea/";
@@ -330,6 +330,7 @@ in
     };
     wmClass = "jetbrains-idea";
     update-channel = "IntelliJ IDEA RELEASE";
+    fhs = [ zlib ];
   };
 
   mps = buildMps rec {
