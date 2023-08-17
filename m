From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] playwright-browsers: init at 1.37
Date: Thu, 17 Aug 2023 13:25:52 +0000
Message-ID: <249738.patch.43c46519170a@nixpkgs.nixlore.dev>
In-Reply-To: <249738@nixpkgs.nixlore.dev>
References: <249738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249738/commits/43c46519170a6f0d40f75e5f55694abcc3f1f1a6
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved out of pkgs/development/web/playwright/driver.nix because modifying driver version
would not propagate to browsers.
---
 .../pytest-playwright/default.nix             |  6 +-
 .../web/playwright-test/wrapped.nix           | 11 ++-
 pkgs/development/web/playwright/browsers.nix  | 72 +++++++++++++++++++
 pkgs/development/web/playwright/driver.nix    | 60 ++--------------
 pkgs/top-level/all-packages.nix               |  1 +
 5 files changed, 90 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/development/web/playwright/browsers.nix

diff --git a/pkgs/development/python-modules/pytest-playwright/default.nix b/pkgs/development/python-modules/pytest-playwright/default.nix
index 3e27b075efa7..4881c5959ac6 100644
--- a/pkgs/development/python-modules/pytest-playwright/default.nix
+++ b/pkgs/development/python-modules/pytest-playwright/default.nix
@@ -2,14 +2,12 @@
 , fetchFromGitHub
 , buildPythonPackage
 , playwright
-, playwright-driver
+, playwright-browsers
 , pytest
 , pytest-base-url
-, pytestCheckHook
 , python-slugify
 , pythonOlder
 , setuptools-scm
-, django
 }:
 
 buildPythonPackage rec {
@@ -47,7 +45,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   preCheck = ''
-    export PLAYWRIGHT_BROWSERS_PATH=${playwright-driver.browsers}
+    export PLAYWRIGHT_BROWSERS_PATH=${playwright-browsers}
   '';
 
   pythonImportsCheck = [
diff --git a/pkgs/development/web/playwright-test/wrapped.nix b/pkgs/development/web/playwright-test/wrapped.nix
index 1557b80765f7..795f17a6ccb9 100644
--- a/pkgs/development/web/playwright-test/wrapped.nix
+++ b/pkgs/development/web/playwright-test/wrapped.nix
@@ -4,16 +4,21 @@
 , fetchurl
 , python3
 , playwright-driver
+, playwright-browsers
 , makeWrapper
 }:
 let
   driver = playwright-driver;
-  browsers = playwright-driver.browsers;
-
 
   # nodeDependencies / package / shell
   playwright-test-raw = (callPackage ./default.nix { })."@playwright/test-${driver.version}";
 
+  /*
+  playwright-test usually installs patched browsers from their servers in a versioned folder
+  such as ~/.cache/ms-playwright/chromium-{browser_revision}
+  playwright-browsers contain the (potentially patched) browsers as expected by playwright, we tell
+  them plawyright-test how to find them via PLAYWRIGHT_BROWSERS_PATH
+  */
   playwright-test = playwright-test-raw.overrideAttrs (oa: {
     nativeBuildInputs = oa.nativeBuildInputs or [ ] ++ [
       makeWrapper
@@ -21,7 +26,7 @@ let
     postInstall = ''
       # you need to set both the path and version else playwright looks into the wrong one
       wrapProgram $out/bin/playwright \
-          --set-default PLAYWRIGHT_BROWSERS_PATH "${browsers}" \
+          --set-default PLAYWRIGHT_BROWSERS_PATH "${playwright-browsers}" \
           --prefix NODE_PATH : ${placeholder "out"}/lib/node_modules
     '';
   });
diff --git a/pkgs/development/web/playwright/browsers.nix b/pkgs/development/web/playwright/browsers.nix
new file mode 100644
index 000000000000..1e1a126a6d62
--- /dev/null
+++ b/pkgs/development/web/playwright/browsers.nix
@@ -0,0 +1,72 @@
+{ lib
+, stdenv
+, chromium
+, ffmpeg
+, git
+, jq
+, nodejs
+, fetchFromGitHub
+, fetchurl
+, makeFontsConf
+, makeWrapper
+, runCommand
+, unzip
+, playwright-driver
+}:
+let
+
+  # playwright.browsers
+
+  browsers-linux = { withChromium ? true }: let
+    fontconfig = makeFontsConf {
+      fontDirectories = [];
+    };
+  in
+    runCommand ("playwright-browsers"
+    + lib.optionalString withChromium "-chromium")
+  {
+    nativeBuildInputs = [
+      makeWrapper
+      jq
+    ];
+  } (''
+    BROWSERS_JSON=${playwright-driver}/package/browsers.json
+  '' + lib.optionalString withChromium ''
+    CHROMIUM_REVISION=$(jq -r '.browsers[] | select(.name == "chromium").revision' $BROWSERS_JSON)
+    mkdir -p $out/chromium-$CHROMIUM_REVISION/chrome-linux
+
+    # See here for the Chrome options:
+    # https://github.com/NixOS/nixpkgs/issues/136207#issuecomment-908637738
+    makeWrapper ${chromium}/bin/chromium $out/chromium-$CHROMIUM_REVISION/chrome-linux/chrome \
+      --set SSL_CERT_FILE /etc/ssl/certs/ca-bundle.crt \
+      --set FONTCONFIG_FILE ${fontconfig}
+  '' + ''
+    FFMPEG_REVISION=$(jq -r '.browsers[] | select(.name == "ffmpeg").revision' $BROWSERS_JSON)
+    mkdir -p $out/ffmpeg-$FFMPEG_REVISION
+    ln -s ${ffmpeg}/bin/ffmpeg $out/ffmpeg-$FFMPEG_REVISION/ffmpeg-linux
+  '');
+
+  browsers-mac = stdenv.mkDerivation {
+    pname = "playwright-browsers";
+    inherit (playwright-driver) version;
+
+    dontUnpack = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      export PLAYWRIGHT_BROWSERS_PATH=$out
+      ${playwright-driver}/bin/playwright install
+      rm -r $out/.links
+
+      runHook postInstall
+    '';
+
+    meta.platforms = lib.platforms.darwin;
+  };
+
+in
+{
+  inherit browsers-linux;
+  inherit browsers-mac;
+}
diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
index 2ced22b559a0..6c6e701ddd63 100644
--- a/pkgs/development/web/playwright/driver.nix
+++ b/pkgs/development/web/playwright/driver.nix
@@ -70,62 +70,16 @@ let
 
     passthru = {
       inherit filename;
-      browsers = {
-        x86_64-linux = browsers-linux { };
-        aarch64-linux = browsers-linux { };
-        x86_64-darwin = browsers-mac;
-        aarch64-darwin = browsers-mac;
-      }.${system} or throwSystem;
-      browsers-chromium = browsers-linux {};
+      # browsers = {
+      #   x86_64-linux = browsers-linux { };
+      #   aarch64-linux = browsers-linux { };
+      #   x86_64-darwin = browsers-mac;
+      #   aarch64-darwin = browsers-mac;
+      # }.${system} or throwSystem;
+      # browsers-chromium = browsers-linux {};
     };
   });
 
-  browsers-mac = stdenv.mkDerivation {
-    pname = "playwright-browsers";
-    inherit (driver) version;
-
-    dontUnpack = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      export PLAYWRIGHT_BROWSERS_PATH=$out
-      ${driver}/bin/playwright install
-      rm -r $out/.links
-
-      runHook postInstall
-    '';
-
-    meta.platforms = lib.platforms.darwin;
-  };
-
-  browsers-linux = { withChromium ? true }: let
-    fontconfig = makeFontsConf {
-      fontDirectories = [];
-    };
-  in
-    runCommand ("playwright-browsers"
-    + lib.optionalString withChromium "-chromium")
-  {
-    nativeBuildInputs = [
-      makeWrapper
-      jq
-    ];
-  } (''
-    BROWSERS_JSON=${driver}/package/browsers.json
-  '' + lib.optionalString withChromium ''
-    CHROMIUM_REVISION=$(jq -r '.browsers[] | select(.name == "chromium").revision' $BROWSERS_JSON)
-    mkdir -p $out/chromium-$CHROMIUM_REVISION/chrome-linux
 
-    # See here for the Chrome options:
-    # https://github.com/NixOS/nixpkgs/issues/136207#issuecomment-908637738
-    makeWrapper ${chromium}/bin/chromium $out/chromium-$CHROMIUM_REVISION/chrome-linux/chrome \
-      --set SSL_CERT_FILE /etc/ssl/certs/ca-bundle.crt \
-      --set FONTCONFIG_FILE ${fontconfig}
-  '' + ''
-    FFMPEG_REVISION=$(jq -r '.browsers[] | select(.name == "ffmpeg").revision' $BROWSERS_JSON)
-    mkdir -p $out/ffmpeg-$FFMPEG_REVISION
-    ln -s ${ffmpeg}/bin/ffmpeg $out/ffmpeg-$FFMPEG_REVISION/ffmpeg-linux
-  '');
 in
   driver
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2dc6f3b67260..738055e9a167 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12125,6 +12125,7 @@ with pkgs;
 
   playwright = with python3Packages; toPythonApplication playwright;
 
+  playwright-browsers = callPackage ../development/web/playwright/browsers.nix { };
   playwright-driver = callPackage ../development/web/playwright/driver.nix { };
   playwright-test = callPackage ../development/web/playwright-test/wrapped.nix { };
 
