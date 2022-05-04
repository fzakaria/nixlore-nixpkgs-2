From: "techknowlogick" <techknowlogick@gitea.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playwright: init at 1.22.0
Date: Wed, 04 May 2022 20:49:33 +0000
Message-ID: <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
In-Reply-To: <171577@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577/commits/cd562ab8626478bb9669b4c10cb15d5dd51bb5c4
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/playwright/default.nix     | 94 +++++++++++++++++++
 .../python-modules/playwright/driver.nix      | 32 +++++++
 .../python-modules/playwright/update.sh       | 43 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 5 files changed, 173 insertions(+)
 create mode 100644 pkgs/development/python-modules/playwright/default.nix
 create mode 100644 pkgs/development/python-modules/playwright/driver.nix
 create mode 100644 pkgs/development/python-modules/playwright/update.sh

diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
new file mode 100644
index 000000000000..11c514f143ca
--- /dev/null
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -0,0 +1,94 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, python
+, greenlet
+, websockets
+, pyee
+, pillow
+, pixelmatch
+, autobahn
+, pyopenssl
+, service-identity
+, requests
+, objgraph
+, callPackage
+, nodejs
+}:
+
+buildPythonPackage rec {
+  pname = "playwright";
+  version = "1.22.0";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "playwright-python";
+    rev = "v${version}";
+    sha256 = "sha256-nodm1Wts61vRCqjqNX54tD0cQB7uoxx6Eypz7nBR54E=";
+  };
+
+  format = "pyproject";
+
+  playwright-driver = callPackage ./driver.nix { playwrightVersion = version; };
+
+  postPatch = ''
+    # works with pyee 9 as well, which is what nixos has packaged
+    # disables setuptools-scm, as it fails
+    substituteInPlace meta.yaml --replace "- pyee ==8.1.0" ""
+    substituteInPlace setup.py \
+        --replace '"pyee==8.1.0",' "" \
+        --replace '"setuptools-scm==6.3.2",' ""
+    # replace functionality that setuptools-scm provides by adding the version to a file
+    echo 'version = "${version}"' > playwright/_repo_version.py
+  '';
+
+  preBuild = ''
+    mkdir -p driver
+    cp -r ${playwright-driver}/driver ./
+  '';
+
+  preInstall = ''
+    # pip names the wheel "dist", but when installing it will
+    # expect a properly formatted filename in dist.
+    mv dist dist.orig
+    mkdir -p dist
+    mv dist.orig dist/playwright-${version}-py3-none-any.whl
+  '';
+
+  propagatedBuildInputs = [
+    playwright-driver
+    greenlet
+    websockets
+    pyee
+    pillow
+    pixelmatch
+    autobahn
+    pyopenssl
+    service-identity
+    requests
+    objgraph
+  ];
+
+  # skip tests because they require network access
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "playwright"
+  ];
+
+  postInstall = ''
+    # use nix's nodejs instead of playwright's nodejs
+    substituteInPlace "$out/lib/${python.libPrefix}/site-packages/playwright/driver/playwright.sh" \
+      --replace '"$SCRIPT_PATH/node"' '"${nodejs}/bin/node"'
+  '';
+
+  meta = with lib; {
+    description = "Python version of the Playwright testing and automation library";
+    homepage = "https://github.com/microsoft/playwright-python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ techknowlogick ];
+    platforms = [ "aarch64-linux" "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
+  };
+}
diff --git a/pkgs/development/python-modules/playwright/driver.nix b/pkgs/development/python-modules/playwright/driver.nix
new file mode 100644
index 000000000000..bfc454049db8
--- /dev/null
+++ b/pkgs/development/python-modules/playwright/driver.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, fetchurl
+, playwrightVersion
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+  selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
+  suffix = selectSystem {
+    x86_64-linux = "linux";
+    aarch64-linux = "linux-arm64";
+    x86_64-darwin = "mac";
+    aarch64-darwin = "mac-arm64";
+  };
+  sha256 = selectSystem {
+    x86_64-linux = "sha256-RyTYrIBMIFuIfr/WRH+qXf3DcQvEDLBePD1PeKzY93c=";
+    aarch64-linux = "sha256-u5OtIVygcVQALqxWO/bEhf7jaGC6PtY/1sqrb5GH/kM=";
+    x86_64-darwin = "sha256-KTg4nt/MZL7PzBCsU0Y9Pq9j2QEbG3iOdhWdC66romQ=";
+    aarch64-darwin = "sha256-xdrWn+fZC0QbUe3uCqWErtTaSKWOIwp+0zLLSFXnA/A=";
+  };
+in
+fetchurl {
+  name = "playwright-driver";
+  url = "https://playwright.azureedge.net/builds/driver/playwright-${playwrightVersion}-${suffix}.zip";
+  inherit sha256;
+  recursiveHash = true;
+  downloadToTemp = true;
+  postFetch = ''
+    mkdir -p $out/driver/
+    install "$downloadedFile" $out/driver/playwright-${playwrightVersion}-${suffix}.zip
+  '';
+}
diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
new file mode 100644
index 000000000000..d94f5253ed9e
--- /dev/null
+++ b/pkgs/development/python-modules/playwright/update.sh
@@ -0,0 +1,43 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused gawk nix-prefetch common-updater-scripts
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_DRV="$ROOT/driver.nix"
+if [ ! -f "$NIX_DRV" ]; then
+  echo "ERROR: cannot find driver.nix in $ROOT"
+  exit 1
+fi
+
+fetch_arch() {
+  VER="$1"; ARCH="$2"
+  URL="https://playwright.azureedge.net/builds/driver/playwright-${VER}-${ARCH}.zip"
+  nix-prefetch "{ stdenv, fetchzip }:
+stdenv.mkDerivation rec {
+  pname = \"playwright-driver\"; version = \"${VER}\";
+  src = fetchzip { url = \"$URL\"; postFetch = \"mkdir -p \$out/driver && install \$downloadedFile \$out/driver/playwright-${VER}-${ARCH}.zip\"; };
+}
+"
+}
+
+replace_sha() {
+  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
+}
+
+# https://playwright.azureedge.net/builds/driver/playwright-1.21.0-mac-arm64.zip
+PLAYWRIGHT_VER=$(curl -Ls -w "%{url_effective}" -o /dev/null https://github.com/microsoft/playwright-python/releases/latest | awk -F'/' '{print $NF}' | sed 's/v//')
+
+PLAYWRIGHT_LINUX_X64_SHA256=$(fetch_arch "$PLAYWRIGHT_VER" "linux")
+PLAYWRIGHT_DARWIN_X64_SHA256=$(fetch_arch "$PLAYWRIGHT_VER" "mac")
+PLAYWRIGHT_LINUX_AARCH64_SHA256=$(fetch_arch "$PLAYWRIGHT_VER" "linux-arm64")
+PLAYWRIGHT_DARWIN_AARCH64_SHA256=$(fetch_arch "$PLAYWRIGHT_VER" "mac-arm64")
+
+sed -i "s/version = \"[^\$]*\"/version = \"$PLAYWRIGHT_VER\"/" "$ROOT/default.nix"
+
+replace_sha "x86_64-linux" "$PLAYWRIGHT_LINUX_X64_SHA256"
+replace_sha "x86_64-darwin" "$PLAYWRIGHT_DARWIN_X64_SHA256"
+replace_sha "aarch64-linux" "$PLAYWRIGHT_LINUX_AARCH64_SHA256"
+replace_sha "aarch64-darwin" "$PLAYWRIGHT_DARWIN_AARCH64_SHA256"
+
+cd ../../../.. && update-source-version playwright "$PLAYWRIGHT_VER" --file=pkgs/development/python-modules/playwright/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a795adbc4db..db7f750fb407 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9362,6 +9362,8 @@ with pkgs;
 
   playbar2 = libsForQt5.callPackage ../applications/audio/playbar2 { };
 
+  playwright = with python3Packages; toPythonApplication playwright;
+
   plujain-ramp = callPackage ../applications/audio/plujain-ramp { };
 
   inherit (callPackage ../servers/plik { })
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dbdaba232b4b..e17477674450 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6342,6 +6342,8 @@ in {
 
   pkuseg = callPackage ../development/python-modules/pkuseg { };
 
+  playwright = callPackage ../development/python-modules/playwright { };
+
   pmsensor = callPackage ../development/python-modules/pmsensor { };
 
   ppdeep = callPackage ../development/python-modules/ppdeep { };
