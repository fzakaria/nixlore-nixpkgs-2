From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] revert some
Date: Thu, 17 Aug 2023 13:25:53 +0000
Message-ID: <249738.patch.b10ec53f22ac@nixpkgs.nixlore.dev>
In-Reply-To: <249738@nixpkgs.nixlore.dev>
References: <249738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249738/commits/b10ec53f22ac84b54fa8b426f92977337952a46d
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-playwright/default.nix             |  4 ++--
 .../web/playwright-test/wrapped.nix           |  5 +++--
 pkgs/development/web/playwright/driver.nix    | 19 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  1 -
 4 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-playwright/default.nix b/pkgs/development/python-modules/pytest-playwright/default.nix
index 4881c5959ac6..47af23f75cbd 100644
--- a/pkgs/development/python-modules/pytest-playwright/default.nix
+++ b/pkgs/development/python-modules/pytest-playwright/default.nix
@@ -2,7 +2,7 @@
 , fetchFromGitHub
 , buildPythonPackage
 , playwright
-, playwright-browsers
+, playwright-driver
 , pytest
 , pytest-base-url
 , python-slugify
@@ -45,7 +45,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   preCheck = ''
-    export PLAYWRIGHT_BROWSERS_PATH=${playwright-browsers}
+    export PLAYWRIGHT_BROWSERS_PATH=${playwright-driver.browsers}
   '';
 
   pythonImportsCheck = [
diff --git a/pkgs/development/web/playwright-test/wrapped.nix b/pkgs/development/web/playwright-test/wrapped.nix
index 795f17a6ccb9..cba367d27217 100644
--- a/pkgs/development/web/playwright-test/wrapped.nix
+++ b/pkgs/development/web/playwright-test/wrapped.nix
@@ -4,11 +4,12 @@
 , fetchurl
 , python3
 , playwright-driver
-, playwright-browsers
 , makeWrapper
 }:
 let
   driver = playwright-driver;
+  browsers = playwright-driver.browsers;
+
 
   # nodeDependencies / package / shell
   playwright-test-raw = (callPackage ./default.nix { })."@playwright/test-${driver.version}";
@@ -26,7 +27,7 @@ let
     postInstall = ''
       # you need to set both the path and version else playwright looks into the wrong one
       wrapProgram $out/bin/playwright \
-          --set-default PLAYWRIGHT_BROWSERS_PATH "${playwright-browsers}" \
+          --set-default PLAYWRIGHT_BROWSERS_PATH "${browsers}" \
           --prefix NODE_PATH : ${placeholder "out"}/lib/node_modules
     '';
   });
diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
index 6c6e701ddd63..a8103009a78b 100644
--- a/pkgs/development/web/playwright/driver.nix
+++ b/pkgs/development/web/playwright/driver.nix
@@ -11,6 +11,7 @@
 , makeWrapper
 , runCommand
 , unzip
+, callPackage
 }:
 let
   inherit (stdenv.hostPlatform) system;
@@ -68,15 +69,17 @@ let
       runHook postInstall
     '';
 
-    passthru = {
+    passthru = let
+      browsers = callPackage ./browsers.nix { };
+    in {
       inherit filename;
-      # browsers = {
-      #   x86_64-linux = browsers-linux { };
-      #   aarch64-linux = browsers-linux { };
-      #   x86_64-darwin = browsers-mac;
-      #   aarch64-darwin = browsers-mac;
-      # }.${system} or throwSystem;
-      # browsers-chromium = browsers-linux {};
+      browsers = {
+        x86_64-linux = browsers.browsers-linux { };
+        aarch64-linux = browsers.browsers-linux { };
+        x86_64-darwin = browsers.browsers-mac;
+        aarch64-darwin = browsers.browsers-mac;
+      }.${system} or throwSystem;
+      browsers-chromium = browsers.browsers-linux {};
     };
   });
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 738055e9a167..2dc6f3b67260 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12125,7 +12125,6 @@ with pkgs;
 
   playwright = with python3Packages; toPythonApplication playwright;
 
-  playwright-browsers = callPackage ../development/web/playwright/browsers.nix { };
   playwright-driver = callPackage ../development/web/playwright/driver.nix { };
   playwright-test = callPackage ../development/web/playwright-test/wrapped.nix { };
 
