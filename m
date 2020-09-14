From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] chromium.withPackages/chromium-extensions: init
Date: Mon, 14 Sep 2020 22:51:05 +0000
Message-ID: <98014.patch.af7ad77621cb@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014/commits/af7ad77621cbc80469ffcde11152e81051e1dbe6
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolve #76863.

This supports the syntax:

    (chromium.withPackages(ps: [
      ps.<extension-package>
    ]))

Upon investigation into the many api's chromium has had for loading
extensions over the years, it appears that the only remaining way to
load extensions from a local path is by flag which indicates that adding
them to the wrapper like this is the only sane option. Chromium's
existing plugins.nix already does most of the lifting towards creating
the wrapper.

This also adds a builder -- buildChromiumExtension -- which basically just
requires that the current working directory be the plugin in the
installPhase.
---
 .../networking/browsers/chromium/default.nix  |  9 +++--
 .../networking/browsers/chromium/plugins.nix  | 20 +++++++++--
 .../browsers/ungoogled-chromium/default.nix   |  9 +++--
 .../browsers/ungoogled-chromium/plugins.nix   | 20 +++++++++--
 .../build-chromium-extension.nix              | 33 +++++++++++++++++++
 pkgs/misc/chromium-extensions/default.nix     |  5 +++
 6 files changed, 88 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/misc/chromium-extensions/build-chromium-extension.nix
 create mode 100644 pkgs/misc/chromium-extensions/default.nix

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index e4bde5122270..f964e430c04e 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -1,4 +1,4 @@
-{ newScope, config, stdenv, fetchurl, makeWrapper
+args@{ newScope, config, stdenv, fetchurl, makeWrapper
 , llvmPackages_11, ed, gnugrep, coreutils, xdg_utils
 , glib, gtk3, gnome3, gsettings-desktop-schemas, gn, fetchgit
 , libva ? null
@@ -20,6 +20,7 @@
 , cupsSupport ? true
 , pulseSupport ? config.pulseaudio or stdenv.isLinux
 , commandLineArgs ? ""
+, enableExtensions ? [ ]
 }:
 
 let
@@ -61,6 +62,7 @@ let
 
     plugins = callPackage ./plugins.nix {
       inherit enablePepperFlash;
+      inherit enableExtensions;
     };
   };
 
@@ -223,10 +225,13 @@ in stdenv.mkDerivation {
 
   inherit (chromium.browser) packageName;
   meta = chromium.browser.meta;
-  passthru = {
+  passthru = rec {
     inherit (chromium) upstream-info browser;
     mkDerivation = chromium.mkChromiumDerivation;
     inherit chromeSrc sandboxExecutableName;
     updateScript = ./update.py;
+
+    pkgs = callPackage ../../../../misc/chromium-extensions { };
+    withPackages = f: callPackage ../chromium (args // { enableExtensions = f pkgs; });
   };
 }
diff --git a/pkgs/applications/networking/browsers/chromium/plugins.nix b/pkgs/applications/networking/browsers/chromium/plugins.nix
index c725f87d3a27..75e88e6cfcb8 100644
--- a/pkgs/applications/networking/browsers/chromium/plugins.nix
+++ b/pkgs/applications/networking/browsers/chromium/plugins.nix
@@ -1,11 +1,12 @@
 { stdenv, gcc
+, pkgs
 , jshon
 , glib
 , nspr
 , nss
 , fetchzip
 , enablePepperFlash ? false
-
+, enableExtensions ? []
 , upstream-info
 }:
 
@@ -86,7 +87,22 @@ let
       platforms = platforms.x86_64;
     };
   };
+  extensions = stdenv.mkDerivation {
+    name = "chromium-extensions";
+    builder = let
+      extpaths = strings.concatMapStringsSep "," (pkg: pkg + "/lib") enableExtensions;
+    in pkgs.writeScript "builder.sh" ''
+      source $stdenv/setup
 
+      extpaths=${extpaths}
+      ${mkPluginInfo {
+        allowedVars = [ "extpaths"];
+        flags = [
+          "--load-extension=@extpaths@"
+        ];
+      }}
+    '';
+  };
 in {
-  enabled = optional enablePepperFlash flash;
+  enabled = optional enablePepperFlash flash ++ optional (enableExtensions != null) extensions;
 }
diff --git a/pkgs/applications/networking/browsers/ungoogled-chromium/default.nix b/pkgs/applications/networking/browsers/ungoogled-chromium/default.nix
index 7c581ee633f6..833f653520f3 100644
--- a/pkgs/applications/networking/browsers/ungoogled-chromium/default.nix
+++ b/pkgs/applications/networking/browsers/ungoogled-chromium/default.nix
@@ -1,4 +1,4 @@
-{ newScope, config, stdenv, fetchurl, makeWrapper
+args@{ newScope, config, stdenv, fetchurl, makeWrapper
 , llvmPackages_10, llvmPackages_11, ed, gnugrep, coreutils, xdg_utils
 , glib, gtk3, gnome3, gsettings-desktop-schemas, gn, fetchgit
 , libva ? null
@@ -21,6 +21,7 @@
 , cupsSupport ? true
 , pulseSupport ? config.pulseaudio or stdenv.isLinux
 , commandLineArgs ? ""
+, enableExtensions ? [ ]
 }:
 
 let
@@ -74,6 +75,7 @@ let
 
     plugins = callPackage ./plugins.nix {
       inherit enablePepperFlash;
+      inherit enableExtensions;
     };
 
     ungoogled-chromium = callPackage ./ungoogled.nix {};
@@ -238,10 +240,13 @@ in stdenv.mkDerivation {
 
   inherit (chromium.browser) packageName;
   meta = chromium.browser.meta;
-  passthru = {
+  passthru = rec {
     inherit (chromium) upstream-info browser;
     mkDerivation = chromium.mkChromiumDerivation;
     inherit chromeSrc sandboxExecutableName;
     updateScript = ./update.py;
+
+    pkgs = callPackage ../../../../misc/chromium-extensions { };
+    withPackages = f: callPackage ../ungoogled-chromium (args // { enableExtensions = f pkgs; });
   };
 }
diff --git a/pkgs/applications/networking/browsers/ungoogled-chromium/plugins.nix b/pkgs/applications/networking/browsers/ungoogled-chromium/plugins.nix
index c725f87d3a27..75e88e6cfcb8 100644
--- a/pkgs/applications/networking/browsers/ungoogled-chromium/plugins.nix
+++ b/pkgs/applications/networking/browsers/ungoogled-chromium/plugins.nix
@@ -1,11 +1,12 @@
 { stdenv, gcc
+, pkgs
 , jshon
 , glib
 , nspr
 , nss
 , fetchzip
 , enablePepperFlash ? false
-
+, enableExtensions ? []
 , upstream-info
 }:
 
@@ -86,7 +87,22 @@ let
       platforms = platforms.x86_64;
     };
   };
+  extensions = stdenv.mkDerivation {
+    name = "chromium-extensions";
+    builder = let
+      extpaths = strings.concatMapStringsSep "," (pkg: pkg + "/lib") enableExtensions;
+    in pkgs.writeScript "builder.sh" ''
+      source $stdenv/setup
 
+      extpaths=${extpaths}
+      ${mkPluginInfo {
+        allowedVars = [ "extpaths"];
+        flags = [
+          "--load-extension=@extpaths@"
+        ];
+      }}
+    '';
+  };
 in {
-  enabled = optional enablePepperFlash flash;
+  enabled = optional enablePepperFlash flash ++ optional (enableExtensions != null) extensions;
 }
diff --git a/pkgs/misc/chromium-extensions/build-chromium-extension.nix b/pkgs/misc/chromium-extensions/build-chromium-extension.nix
new file mode 100644
index 000000000000..e49724547f63
--- /dev/null
+++ b/pkgs/misc/chromium-extensions/build-chromium-extension.nix
@@ -0,0 +1,33 @@
+{ stdenv, pkgs }:
+{
+  buildChromiumExtension = args @ {
+    name ? "${args.pname}-${args.version}",
+    namePrefix ? "chromium-extension-",
+    src ? "",
+    unpackPhase ? "",
+    configurePhase ? "",
+    buildPhase ? "",
+    preInstall ? "",
+    postInstall ? "",
+    ...
+  }:
+    stdenv.mkDerivation(args // {
+      name = namePrefix + name;
+
+      inherit configurePhase buildPhase preInstall postInstall;
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out/lib
+        cp -r . $out/lib
+
+        runHook postInstall
+      '';
+
+      doInstallCheck = true;
+      installCheckPhase = ''
+        test -e $out/lib/manifest.json || (echo "INVALID EXTENSION: missing manifest.json" && exit 1)
+      '';
+    });
+}
diff --git a/pkgs/misc/chromium-extensions/default.nix b/pkgs/misc/chromium-extensions/default.nix
new file mode 100644
index 000000000000..edcb500b4b28
--- /dev/null
+++ b/pkgs/misc/chromium-extensions/default.nix
@@ -0,0 +1,5 @@
+{ stdenv, pkgs }:
+let
+  inherit (import ./build-chromium-extension.nix { inherit stdenv pkgs; }) buildChromiumExtension;
+in {
+}
