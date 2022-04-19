From: "Jason Pickens" <jasonpickensnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cypress: add darwin support
Date: Tue, 19 Apr 2022 04:09:06 +0000
Message-ID: <169273.patch.dc5d9948ce77@nixpkgs.nixlore.dev>
In-Reply-To: <169273@nixpkgs.nixlore.dev>
References: <169273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169273/commits/dc5d9948ce772660c6e8339fa4ff0f1c0e9c4576
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/cypress/darwin.nix    | 41 ++++++++++++
 pkgs/development/web/cypress/default.nix   | 75 +++------------------
 pkgs/development/web/cypress/linux.nix     | 76 ++++++++++++++++++++++
 pkgs/development/web/cypress/packages.json | 14 ++++
 pkgs/development/web/cypress/update.py     | 67 +++++++++++++++++++
 pkgs/development/web/cypress/update.sh     | 10 ---
 6 files changed, 206 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/development/web/cypress/darwin.nix
 create mode 100644 pkgs/development/web/cypress/linux.nix
 create mode 100644 pkgs/development/web/cypress/packages.json
 create mode 100755 pkgs/development/web/cypress/update.py
 delete mode 100755 pkgs/development/web/cypress/update.sh

diff --git a/pkgs/development/web/cypress/darwin.nix b/pkgs/development/web/cypress/darwin.nix
new file mode 100644
index 000000000000..504ed13dc183
--- /dev/null
+++ b/pkgs/development/web/cypress/darwin.nix
@@ -0,0 +1,41 @@
+{ callPackage
+, fetchzip
+, lib
+, stdenvNoCC
+}:
+
+args@{ meta
+, pname
+, src
+, version
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit pname version;
+
+  src = fetchzip (args.src // {
+    stripRoot = false;
+  });
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R Cypress.app "$out/Applications"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.py;
+
+    tests = {
+      example = callPackage ./cypress-example-kitchensink { };
+    };
+  };
+
+  meta = with lib; args.meta // {
+    platforms = [ "aarch64-darwin" "x86_64-darwin" ];
+    maintainers = with maintainers; [ steinybot ];
+  };
+}
diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
index 0a726d18b1b4..7208e11cfc6b 100644
--- a/pkgs/development/web/cypress/default.nix
+++ b/pkgs/development/web/cypress/default.nix
@@ -1,77 +1,18 @@
-{ alsa-lib
-, autoPatchelfHook
-, callPackage
-, fetchzip
-, gtk2
-, gtk3
+{ callPackage
 , lib
-, mesa
-, nss
 , stdenv
-, udev
-, unzip
-, wrapGAppsHook
-, xorg
 }:
 
-stdenv.mkDerivation rec {
+let
   pname = "cypress";
-  version = "9.5.4";
-
-  src = fetchzip {
-    url = "https://cdn.cypress.io/desktop/${version}/linux-x64/cypress.zip";
-    sha256 = "F4BSIA3ImXwmmki8/FK0t08Gf5S8KMpXNNBIPPJQNsM=";
-  };
-
-  # don't remove runtime deps
-  dontPatchELF = true;
-
-  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook unzip ];
-
-  buildInputs = with xorg; [
-    libXScrnSaver
-    libXdamage
-    libXtst
-    libxshmfence
-  ] ++ [
-    nss
-    gtk2
-    alsa-lib
-    gtk3
-    mesa # for libgbm
-  ];
-
-  runtimeDependencies = [ (lib.getLib udev) ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/opt/cypress
-    cp -vr * $out/opt/cypress/
-    # Let's create the file binary_state ourselves to make the npm package happy on initial verification.
-    # Cypress now verifies version by reading bin/resources/app/package.json
-    mkdir -p $out/bin/resources/app
-    printf '{"version":"%b"}' $version > $out/bin/resources/app/package.json
-    # Cypress now looks for binary_state.json in bin
-    echo '{"verified": true}' > $out/binary_state.json
-    ln -s $out/opt/cypress/Cypress $out/bin/Cypress
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = ./update.sh;
-
-    tests = {
-      example = callPackage ./cypress-example-kitchensink { };
-    };
-  };
-
+  packages = builtins.fromJSON (lib.readFile ./packages.json);
+  version = packages.version;
   meta = with lib; {
     description = "Fast, easy and reliable testing for anything that runs in a browser";
     homepage = "https://www.cypress.io";
     license = licenses.mit;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ tweber mmahut ];
   };
-}
+  package = if stdenv.isLinux then ./linux.nix else ./darwin.nix;
+  src = if stdenv.isLinux then packages.packages.linux else packages.packages.darwin;
+  mkPackage = callPackage package {};
+in mkPackage { inherit meta pname src version; }
diff --git a/pkgs/development/web/cypress/linux.nix b/pkgs/development/web/cypress/linux.nix
new file mode 100644
index 000000000000..cfaae7404ae9
--- /dev/null
+++ b/pkgs/development/web/cypress/linux.nix
@@ -0,0 +1,76 @@
+{ alsa-lib
+, autoPatchelfHook
+, callPackage
+, fetchzip
+, gtk2
+, gtk3
+, lib
+, mesa
+, nss
+, stdenv
+, udev
+, unzip
+, wrapGAppsHook
+, xorg
+}:
+
+args@{ meta
+, pname
+, src
+, version
+}:
+
+stdenv.mkDerivation rec {
+  inherit pname version;
+
+  src = fetchzip args.src;
+
+  # don't remove runtime deps
+  dontPatchELF = true;
+
+  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook unzip ];
+
+  buildInputs = with xorg; [
+    libXScrnSaver
+    libXdamage
+    libXtst
+    libxshmfence
+  ] ++ [
+    nss
+    gtk2
+    alsa-lib
+    gtk3
+    mesa # for libgbm
+  ];
+
+  runtimeDependencies = [ (lib.getLib udev) ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/opt/cypress
+    cp -vr * $out/opt/cypress/
+    # Let's create the file binary_state ourselves to make the npm package happy on initial verification.
+    # Cypress now verifies version by reading bin/resources/app/package.json
+    mkdir -p $out/bin/resources/app
+    printf '{"version":"%b"}' $version > $out/bin/resources/app/package.json
+    # Cypress now looks for binary_state.json in bin
+    echo '{"verified": true}' > $out/binary_state.json
+    ln -s $out/opt/cypress/Cypress $out/bin/Cypress
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.py;
+
+    tests = {
+      example = callPackage ./cypress-example-kitchensink { };
+    };
+  };
+
+  meta = with lib; args.meta // {
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ tweber mmahut ];
+  };
+}
diff --git a/pkgs/development/web/cypress/packages.json b/pkgs/development/web/cypress/packages.json
new file mode 100644
index 000000000000..f828e81bdd66
--- /dev/null
+++ b/pkgs/development/web/cypress/packages.json
@@ -0,0 +1,14 @@
+{
+  "name": "Cypress",
+  "version": "9.5.4",
+  "packages": {
+    "darwin": {
+      "url": "https://cdn.cypress.io/desktop/9.5.4/darwin-x64/cypress.zip",
+      "sha256": "02vzkmdnbq1msq7zg85hybgsrhwwhqvq204ga47wmj4vf2994wnd"
+    },
+    "linux": {
+      "url": "https://cdn.cypress.io/desktop/9.5.4/linux-x64/cypress.zip",
+      "sha256": "1hrna3r3qj6h6ibwla5wjizhckxpni9grg28k8k7r6f81lh5500p"
+    }
+  }
+}
diff --git a/pkgs/development/web/cypress/update.py b/pkgs/development/web/cypress/update.py
new file mode 100755
index 000000000000..4178b378732e
--- /dev/null
+++ b/pkgs/development/web/cypress/update.py
@@ -0,0 +1,67 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p python3 python3.pkgs.requests unzip
+
+import json
+import logging
+import pathlib
+import requests
+import subprocess
+import sys
+import tempfile
+
+updates_url = "https://cdn.cypress.io/desktop/"
+packages_file_path = pathlib.Path(__file__).parent.joinpath("packages.json").resolve()
+platform_names = {"darwin", "linux"}
+
+logging.basicConfig(stream=sys.stdout, level=logging.DEBUG)
+
+
+def download_packages_info():
+    logging.info("Checking for updates from %s", updates_url)
+    updates_response = requests.get(updates_url)
+    updates_response.raise_for_status()
+    return updates_response.json()
+
+
+def check_version(versions):
+    if packages_file_path.is_file():
+        with open(packages_file_path, "r") as packages_file:
+            old_packages = json.load(packages_file)
+            if old_packages["version"] == versions["version"]:
+                logging.info("Current version %s is the latest", versions["version"])
+                sys.exit()
+
+
+def calculate_sha256(platform, package):
+    url = package["url"]
+    logging.info("Calculating SHA-256 for %s", url)
+    if platform == "darwin":
+        # nix-prefetch-url does not work when using fetchzip with stripRoot = false.
+        result = subprocess.run(["nix-prefetch-url", url, "--print-path"], capture_output=True, check=True, text=True)
+        zip_path = result.stdout.splitlines()[-1]
+        with tempfile.TemporaryDirectory() as temp_dir:
+            subprocess.run(["unzip", zip_path, "-d", temp_dir], check=True)
+            result = subprocess.run(["nix-hash", temp_dir, "--type", "sha256", "--base32"], capture_output=True, check=True, text=True)
+    else:
+        result = subprocess.run(["nix-prefetch-url", url, "--unpack"], capture_output=True, check=True, text=True)
+    return result.stdout.strip()
+
+
+def write_packages(packages):
+    with open(packages_file_path, "w") as packages_file:
+        json.dump(packages, packages_file, indent=2)
+        packages_file.write("\n")
+
+
+packages = download_packages_info()
+check_version(packages)
+
+package_sources = {
+    platform: package | { "sha256": calculate_sha256(platform, package) }
+    for (platform, package)
+    in packages["packages"].items()
+    if platform in platform_names
+}
+packages["packages"] = package_sources
+
+write_packages(packages)
diff --git a/pkgs/development/web/cypress/update.sh b/pkgs/development/web/cypress/update.sh
deleted file mode 100755
index f8389b517c32..000000000000
--- a/pkgs/development/web/cypress/update.sh
+++ /dev/null
@@ -1,10 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts curl jq
-
-set -euo pipefail
-
-basedir="$(git rev-parse --show-toplevel)"
-version="$(curl -sL https://cdn.cypress.io/desktop/ | jq '.version' --raw-output)"
-
-cd "$basedir"
-update-source-version cypress "$version"
