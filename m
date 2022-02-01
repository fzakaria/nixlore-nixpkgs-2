From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] zammad: patch ruby 2.7 version
Date: Tue, 01 Feb 2022 12:36:30 +0000
Message-ID: <157693.patch.c270d3d52705@nixpkgs.nixlore.dev>
In-Reply-To: <157693@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693/commits/c270d3d52705b76ff0dc5e6c6453e4c07f70a30d
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/misc/zammad/default.nix         | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
index 8060f582851e..e267bb52dcdc 100644
--- a/pkgs/applications/networking/misc/zammad/default.nix
+++ b/pkgs/applications/networking/misc/zammad/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, applyPatches
 , bundlerEnv
 , defaultGemConfig
 , callPackage
@@ -20,7 +21,18 @@ let
   pname = "zammad";
   version = "5.0.2";
 
-  sourceDir = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./source.json));
+  sourceDir = applyPatches "zammad-patched" {
+
+    src = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./source.json));
+
+    patches = [ ./0001-nulldb.patch ];
+
+    postPatch = ''
+      sed -i -e "s|ruby '2.7.4'|ruby '${ruby_2_7.version}'|" Gemfile
+      sed -i -e "s|ruby 2.7.4p191|ruby ${ruby_2_7.version}|" Gemfile.lock
+      sed -i -e "s|2.7.4|${ruby_2_7.version}|" .ruby-version
+    '';
+  };
 
   databaseConfig = writeText "database.yml" ''
     production:
@@ -87,10 +99,6 @@ in stdenv.mkDerivation {
 
   src = sourceDir;
 
-  patches = [
-    ./0001-nulldb.patch
-  ];
-
   buildInputs = [
     rubyEnv
     rubyEnv.wrappedRuby
