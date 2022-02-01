From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] minor changes
Date: Tue, 01 Feb 2022 12:36:38 +0000
Message-ID: <157693.patch.00e74ad907f9@nixpkgs.nixlore.dev>
In-Reply-To: <157693@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693/commits/00e74ad907f9e9c57be90bf3983d2f7ea7442b56
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/zammad.nix    |  6 +++---
 .../networking/misc/zammad/default.nix           | 16 ++++++----------
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index 245e3eea5dfd..13516f154361 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -248,15 +248,15 @@ in
       wantedBy = [ "multi-user.target" ];
       preStart = ''
         # Blindly copy the whole project here.
-        chmod -R u+w .
+        chmod -R +w .
         rm -rf ./public/assets/*
         rm -rf ./tmp/*
         rm -rf ./log/*
         cp -r --no-preserve=owner ${cfg.package}/* .
-        chmod -R u+w .
+        chmod -R +w .
         # config file
         cp ${databaseConfig} ./config/database.yml
-        chmod -R u+w .
+        chmod -R +w .
         ${optionalString (cfg.database.passwordFile != null) ''
         {
           echo -n "  password: "
diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
index 203ede07305e..97e760953183 100644
--- a/pkgs/applications/networking/misc/zammad/default.nix
+++ b/pkgs/applications/networking/misc/zammad/default.nix
@@ -21,7 +21,7 @@ let
   pname = "zammad";
   version = "5.0.2";
 
-  sourceDir = applyPatches {
+  src = applyPatches {
 
     src = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./source.json));
 
@@ -52,7 +52,7 @@ let
     #   https://docs.zammad.org/en/latest/prerequisites/software.html#ruby-programming-language
     inherit ruby_2_7;
 
-    gemdir = sourceDir;
+    gemdir = src;
     gemset = ./gemset.nix;
     groups = [
       "assets"
@@ -86,19 +86,15 @@ let
 
   yarnEnv = yarn2nix-moretea.mkYarnPackage {
     pname = "${pname}-node-modules";
-    inherit version;
-    src = sourceDir;
+    inherit version src;
     yarnLock = ./yarn.lock;
     yarnNix = ./yarn.nix;
-    packageJSON = sourceDir + "/package.json";
+    packageJSON = src + "/package.json";
   };
 
 in
 stdenv.mkDerivation {
-  name = "${pname}-${version}";
-  inherit pname version;
-
-  src = sourceDir;
+  inherit pname version src;
 
   buildInputs = [
     rubyEnv
@@ -138,6 +134,6 @@ stdenv.mkDerivation {
     homepage = "https://zammad.org";
     license = licenses.agpl3Plus;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ n0emis ];
+    maintainers = with maintainers; [ n0emis garbas taeer ];
   };
 }
