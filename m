From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkYarnPackage: Change default arguments
Date: Fri, 07 Jan 2022 00:17:43 +0000
Message-ID: <153782.patch.aff72617ab1b@nixpkgs.nixlore.dev>
In-Reply-To: <153782@nixpkgs.nixlore.dev>
References: <153782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153782/commits/aff72617ab1b91b865ebbf3f15bce1da4773c3bf
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packageJSON default was overwritten by literally every package using it, since
the default produces IFD which is forbidden in nixpkgs. `./package.json` would be
a good default, but that doesn't work because of the nature of relative paths.

The yarnLock argument was overwritten in about 70% of the packages (but to different
values respectively), so the default value was removed.

mkYarnWorkspace was changed the same way but it doesn't matter because nobody uses it.
(What is even a workspace, in that context?)
---
 .../instant-messengers/element/element-desktop.nix    |  3 ++-
 .../networking/powerdns-admin/default.nix             |  1 +
 .../tools/yarn2nix-moretea/yarn2nix/default.nix       | 11 ++++++-----
 pkgs/servers/gotify/ui.nix                            |  1 +
 pkgs/servers/mastodon/default.nix                     |  1 +
 pkgs/servers/matrix-appservice-discord/default.nix    |  1 +
 pkgs/servers/web-apps/lemmy/ui.nix                    |  5 +++--
 7 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
index bce13052e5ac..7b255db6fa55 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
@@ -33,9 +33,10 @@ mkYarnPackage rec {
 
   packageJSON = ./element-desktop-package.json;
   offlineCache = fetchYarnDeps {
-    yarnLock = src + "/yarn.lock";
+    inherit yarnLock;
     sha256 = pinData.desktopYarnHash;
   };
+  yarnLock = src + "/yarn.lock";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/applications/networking/powerdns-admin/default.nix b/pkgs/applications/networking/powerdns-admin/default.nix
index 8ea5c4904f11..d8cff28ff1ca 100644
--- a/pkgs/applications/networking/powerdns-admin/default.nix
+++ b/pkgs/applications/networking/powerdns-admin/default.nix
@@ -33,6 +33,7 @@ let
     inherit src version;
     packageJSON = ./package.json;
     yarnNix = ./yarndeps.nix;
+    yarnLock = src + "/yarn.lock";
 
     nativeBuildInputs = pythonDeps;
     patchPhase = ''
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
index b0bf715e66e8..fdf771fca5cc 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
@@ -160,8 +160,8 @@ in rec {
 
   mkYarnWorkspace = {
     src,
-    packageJSON ? src + "/package.json",
-    yarnLock ? src + "/yarn.lock",
+    packageJSON,
+    yarnLock,
     packageOverrides ? {},
     ...
   }@attrs:
@@ -228,8 +228,8 @@ in rec {
   mkYarnPackage = {
     name ? null,
     src,
-    packageJSON ? src + "/package.json",
-    yarnLock ? src + "/yarn.lock",
+    packageJSON,
+    yarnLock,
     yarnNix ? mkYarnNix { inherit yarnLock; },
     offlineCache ? importOfflineCache yarnNix,
     yarnFlags ? defaultYarnFlags,
@@ -373,7 +373,7 @@ in rec {
       } // (attrs.meta or {});
     });
 
-  yarn2nix = mkYarnPackage {
+  yarn2nix = mkYarnPackage rec {
     src =
       let
         src = ./.;
@@ -402,6 +402,7 @@ in rec {
     # source results in an error in restricted mode. To circumvent this,
     # we import package.json from the unfiltered source
     packageJSON = ./package.json;
+    yarnLock = src + "/yarn.lock";
 
     yarnFlags = defaultYarnFlags ++ ["--production=true"];
 
diff --git a/pkgs/servers/gotify/ui.nix b/pkgs/servers/gotify/ui.nix
index e7350c7d35be..b3c59c8d597c 100644
--- a/pkgs/servers/gotify/ui.nix
+++ b/pkgs/servers/gotify/ui.nix
@@ -7,6 +7,7 @@ yarn2nix-moretea.mkYarnPackage rec {
 
   packageJSON = ./package.json;
   yarnNix = ./yarndeps.nix;
+  yarnLock = src + "/yarn.lock";
 
   version = import ./version.nix;
 
diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
index e863451bb5e0..9835af2dcdbf 100644
--- a/pkgs/servers/mastodon/default.nix
+++ b/pkgs/servers/mastodon/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
   mastodon-js-modules = mkYarnPackage {
     pname = "${pname}-modules";
     yarnNix = dependenciesDir + "/yarn.nix";
+    yarnLock = src + "/yarn.lock";
     packageJSON = dependenciesDir + "/package.json";
     inherit src version;
   };
diff --git a/pkgs/servers/matrix-appservice-discord/default.nix b/pkgs/servers/matrix-appservice-discord/default.nix
index 5b0c8d10abb9..64af6c2b4dca 100644
--- a/pkgs/servers/matrix-appservice-discord/default.nix
+++ b/pkgs/servers/matrix-appservice-discord/default.nix
@@ -23,6 +23,7 @@ in mkYarnPackage rec {
 
   packageJSON = ./package.json;
   yarnNix = ./yarn-dependencies.nix;
+  yarnLock = src + "/yarn.lock";
 
   pkgConfig = {
     better-sqlite3 = {
diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
index f140cf071ea9..5f4a69d47fa4 100644
--- a/pkgs/servers/web-apps/lemmy/ui.nix
+++ b/pkgs/servers/web-apps/lemmy/ui.nix
@@ -33,15 +33,16 @@ let
     sha256 = pinData.uiSha256;
   };
 in
-mkYarnPackage {
+mkYarnPackage rec {
 
   inherit src pkgConfig name version;
 
   extraBuildInputs = [ libsass ];
 
   packageJSON = ./package.json;
+  yarnLock = src + "/yarn.lock";
   offlineCache = fetchYarnDeps {
-    yarnLock = src + "/yarn.lock";
+    inherit yarnLock;
     sha256 = pinData.uiYarnDepsSha256;
   };
 
