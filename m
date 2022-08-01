From: "techknowlogick" <techknowlogick@gitea.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playwright: init at 1.22.0
Date: Mon, 01 Aug 2022 08:48:31 +0000
Message-ID: <184511.patch.33dc705bd578@nixpkgs.nixlore.dev>
In-Reply-To: <184511@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511/commits/33dc705bd5785e91eabaa2d440c7b9eeedcc8644
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yannik Rödel <hey@yannik.info>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-modules/playwright/default.nix     | 252 ++++++++++++++++++
 .../playwright/driver-location.patch          |  47 ++++
 .../python-modules/playwright/update.sh       |  41 +++
 pkgs/top-level/all-packages.nix               |   2 +
 pkgs/top-level/python-packages.nix            |   4 +
 5 files changed, 346 insertions(+)
 create mode 100644 pkgs/development/python-modules/playwright/default.nix
 create mode 100644 pkgs/development/python-modules/playwright/driver-location.patch
 create mode 100755 pkgs/development/python-modules/playwright/update.sh

diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
new file mode 100644
index 000000000000..c17eb890949b
--- /dev/null
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -0,0 +1,252 @@
+{ lib
+, stdenv
+, autoPatchelfHook
+, callPackage
+, fetchFromGitHub
+, fetchurl
+, makeWrapper
+, runCommand
+, unzip
+, git
+, nodejs
+, jq
+
+# Python dependencies
+, python
+, buildPythonPackage
+, pythonOlder
+, autobahn
+, greenlet
+, objgraph
+, pillow
+, pixelmatch
+, pyee
+, pyopenssl
+, requests
+, service-identity
+, setuptools-scm
+, setuptools-scm-git-archive
+, websockets
+
+# For building the browser bundle
+, cacert
+, chromium
+, ffmpeg
+, firefox
+, makeFontsConf
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  driverVersion = "1.25.0";
+
+  driver = let
+    suffix = {
+      x86_64-linux = "linux";
+      aarch64-linux = "linux-arm64";
+      x86_64-darwin = "mac";
+      aarch64-darwin = "mac-arm64";
+    }.${system} or throwSystem;
+    filename = "playwright-${driverVersion}-${suffix}.zip";
+  in stdenv.mkDerivation {
+    pname = "playwright-driver";
+    version = driverVersion;
+
+    src = fetchurl {
+      url = "https://playwright.azureedge.net/builds/driver/${filename}";
+      sha256 = {
+        x86_64-linux = "1nah45q9mihzkz2hqx6dwn7ac88vc22m5zspr23hc7dd1q4ll4ys";
+        aarch64-linux = "0wg4z2gb2fhvv4c2gjm6ncvbg9bkaavzq76x1bmm4lsnhjz312hp";
+        x86_64-darwin = "1nd6ll6dj0aqic3hh65y0br051ckbcap8spqbvzm19g8dn7vgv7m";
+        aarch64-darwin = "08qrzahmdhdv8flfjb58m27dqihq8jc4gwix6knc71209a9x8b83";
+      }.${system} or throwSystem;
+    };
+    sourceRoot = ".";
+
+    nativeBuildInputs = [ unzip ];
+    buildInputs = [ nodejs ];
+
+    postPatch = ''
+      # Use Nix's NodeJS instead of the bundled one.
+      substituteInPlace playwright.sh --replace '"$SCRIPT_PATH/node"' '"${nodejs}/bin/node"'
+      rm node
+
+      # Hard-code the script path to be our $out directory. The alternative would be to add
+      # coreutils to the closure and use realpath like the upstream script does.
+      substituteInPlace playwright.sh \
+        --replace 'SCRIPT_PATH="$(cd "$(dirname "$0")" ; pwd -P)"' "SCRIPT_PATH=$out"
+
+      patchShebangs playwright.sh package/bin/*.sh
+    '';
+
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin $out/share/playwright-driver
+      mv playwright.sh package $out/share/playwright-driver/
+      ln -s $out/share/playwright-driver/playwright.sh $out/bin/playwright
+
+      runHook postInstall
+    '';
+
+    passthru = {
+      inherit filename;
+    };
+  };
+
+  browsers-mac = stdenv.mkDerivation {
+    pname = "playwright-browsers";
+    version = driverVersion;
+
+    src = runCommand "playwright-browsers-base" {
+      outputHashMode = "recursive";
+      outputHashAlgo = "sha256";
+      outputHash = {
+        x86_64-darwin = "1nd6ll6dj0aqic3hh65y0br051ckbcap8spqbvzm19g8dn7vgv7m";
+      }.${system} or throwSystem;
+    } ''
+      export PLAYWRIGHT_BROWSERS_PATH=$out
+      ${driver}/bin/playwright install
+      rm -r $out/.links
+    '';
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      mkdir $out
+      cp -r * $out/
+    '';
+
+    doCheck = false;
+  };
+
+  browsers-linux = let
+    fontconfig = makeFontsConf {
+      fontDirectories = [];
+    };
+  in runCommand "playwright-browsers" {
+    nativeBuildInputs = [
+      makeWrapper
+      jq
+    ];
+  } ''
+    BROWSERS_JSON=${driver}/share/playwright-driver/package/browsers.json
+    CHROMIUM_REVISION=$(jq -r '.browsers[] | select(.name == "chromium").revision' $BROWSERS_JSON)
+    FFMPEG_REVISION=$(jq -r '.browsers[] | select(.name == "ffmpeg").revision' $BROWSERS_JSON)
+    FIREFOX_REVISION=$(jq -r '.browsers[] | select(.name == "firefox").revision' $BROWSERS_JSON)
+
+    mkdir -p \
+      $out/chromium-$CHROMIUM_REVISION/chrome-linux \
+      $out/ffmpeg-$FFMPEG_REVISION \
+      $out/firefox-$FIREFOX_REVISION
+
+    # See here for the Chrome options:
+    # https://github.com/NixOS/nixpkgs/issues/136207#issuecomment-908637738
+    makeWrapper ${chromium}/bin/chromium $out/chromium-$CHROMIUM_REVISION/chrome-linux/chrome \
+      --set SSL_CERT_FILE /etc/ssl/certs/ca-bundle.crt \
+      --set FONTCONFIG_FILE ${fontconfig}
+
+    ln -s ${ffmpeg}/bin/ffmpeg $out/ffmpeg-$FFMPEG_REVISION/ffmpeg-linux
+
+    ln -s ${firefox}/bin/firefox $out/firefox-$FIREFOX_REVISION/firefox
+  '';
+in
+buildPythonPackage rec {
+  pname = "playwright";
+  version = "1.25.1";
+  format = "pyproject";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "playwright-python";
+    rev = "v${version}";
+    sha256 = "sha256-K9hVTGGqTx3tTjGrwcLQisp3gq/lLJ/Y0GLDZcikSzw=";
+    leaveDotGit = true;
+  };
+
+  patches = [
+    # This patches two things:
+    # - The driver location, which is now a static package in the Nix store.
+    # - The setup script, which would try to download the driver package from
+    #   a CDN and patch wheels so that they include it. We don't want this
+    #   we have our own driver build.
+    ./driver-location.patch
+  ];
+
+  nativeBuildInputs = [ git setuptools-scm ];
+  propagatedBuildInputs = [
+    autobahn
+    greenlet
+    objgraph
+    pillow
+    pixelmatch
+    pyee
+    pyopenssl
+    requests
+    service-identity
+    websockets
+  ];
+
+  postPatch = ''
+    # The package seems to work with pyee 9 as well, which is what nixpkgs has packaged.
+    substituteInPlace meta.yaml \
+      --replace "pyee ==8.1.0" "pyee"
+    substituteInPlace setup.py \
+      --replace "pyee==8.1.0" "pyee" \
+      --replace "websockets==10.1" "websockets"
+
+    # Skip trying to download and extract the driver. We do this manually in
+    # postInstall instead. See here:
+    # https://github.com/microsoft/playwright-python/blob/v1.25.0/setup.py#L123
+    substituteInPlace setup.py \
+      --replace "self._download_and_extract_local_driver(base_wheel_bundles)" ""
+
+    # Set the correct driver path (this requires the patch file from above).
+    substituteInPlace playwright/_impl/_driver.py \
+      --replace "@driver@" "${driver}/bin/playwright"
+  '';
+
+  preInstall = ''
+    # pip names the wheel "dist", but when installing it will expect a properly formatted filename
+    # in dist.
+    mv dist dist.orig
+    mkdir -p dist
+    mv dist.orig dist/playwright-${version}-py3-none-any.whl
+  '';
+
+  postInstall = ''
+    pushd $out/${python.sitePackages}/playwright
+    ln -s ${driver} driver
+    popd
+  '';
+
+  # Skip tests because they require network access.
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "playwright"
+  ];
+
+  passthru = {
+    inherit driver;
+    browsers = {
+      x86_64-linux = browsers-linux;
+      aarch64-linux = browsers-linux;
+      x86_64-darwin = browsers-mac;
+      aarch64-darwin = browsers-mac;
+    }.${system} or throwSystem;
+  };
+
+  meta = with lib; {
+    description = "Python version of the Playwright testing and automation library";
+    homepage = "https://github.com/microsoft/playwright-python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ techknowlogick yrd ];
+  };
+}
diff --git a/pkgs/development/python-modules/playwright/driver-location.patch b/pkgs/development/python-modules/playwright/driver-location.patch
new file mode 100644
index 000000000000..a7f79840c65d
--- /dev/null
+++ b/pkgs/development/python-modules/playwright/driver-location.patch
@@ -0,0 +1,47 @@
+diff --git a/playwright/_impl/_driver.py b/playwright/_impl/_driver.py
+index f3b911f..d00e509 100644
+--- a/playwright/_impl/_driver.py
++++ b/playwright/_impl/_driver.py
+@@ -23,11 +23,7 @@ from playwright._repo_version import version
+ 
+ 
+ def compute_driver_executable() -> Path:
+-    package_path = Path(inspect.getfile(playwright)).parent
+-    platform = sys.platform
+-    if platform == "win32":
+-        return package_path / "driver" / "playwright.cmd"
+-    return package_path / "driver" / "playwright.sh"
++   return Path("@driver@")
+ 
+ 
+ if sys.version_info.major == 3 and sys.version_info.minor == 7:
+diff --git a/setup.py b/setup.py
+index 3487a6a..05112c2 100644
+--- a/setup.py
++++ b/setup.py
+@@ -141,25 +141,8 @@ class PlaywrightBDistWheelCommand(BDistWheelCommand):
+         base_wheel_location: str = glob.glob(os.path.join(self.dist_dir, "*.whl"))[0]
+         without_platform = base_wheel_location[:-7]
+         for wheel_bundle in wheels:
+-            download_driver(wheel_bundle["zip_name"])
+-            zip_file = (
+-                f"driver/playwright-{driver_version}-{wheel_bundle['zip_name']}.zip"
+-            )
+-            with zipfile.ZipFile(zip_file, "r") as zip:
+-                extractall(zip, f"driver/{wheel_bundle['zip_name']}")
+             wheel_location = without_platform + wheel_bundle["wheel"]
+             shutil.copy(base_wheel_location, wheel_location)
+-            with zipfile.ZipFile(wheel_location, "a") as zip:
+-                driver_root = os.path.abspath(f"driver/{wheel_bundle['zip_name']}")
+-                for dir_path, _, files in os.walk(driver_root):
+-                    for file in files:
+-                        from_path = os.path.join(dir_path, file)
+-                        to_path = os.path.relpath(from_path, driver_root)
+-                        zip.write(from_path, f"playwright/driver/{to_path}")
+-                zip.writestr(
+-                    "playwright/driver/README.md",
+-                    f"{wheel_bundle['wheel']} driver package",
+-                )
+         os.remove(base_wheel_location)
+         if InWheel:
+             for whlfile in glob.glob(os.path.join(self.dist_dir, "*.whl")):
diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
new file mode 100755
index 000000000000..21696c5c6018
--- /dev/null
+++ b/pkgs/development/python-modules/playwright/update.sh
@@ -0,0 +1,41 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused gawk nix-prefetch common-updater-scripts
+
+set -euo pipefail
+
+# This is the target version of playwright-python we want to update to. Find out
+# what's the current one here:
+# https://pypi.org/project/playwright/
+TARGET_VERSION="1.25.1"
+
+# The driver version required for the specific Playwright version we have is
+# hard-coded here:
+# https://github.com/microsoft/playwright-python/blob/v1.25.1/setup.py#L33
+# Most of the time, this should be the latest stable release of the Node-based
+# Playwright version, but that isn't a guarantee, so this needs to be specified
+# as well:
+DRIVER_VERSION="1.25.0"
+
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_FILE="$ROOT/default.nix"
+
+fetch_driver_arch() {
+  VERSION="$1"
+  ARCH="$2"
+  nix-prefetch-url "https://playwright.azureedge.net/builds/driver/playwright-${VERSION}-${ARCH}.zip"
+}
+
+replace_sha() {
+  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_FILE"
+}
+
+# Replace SHAs for the driver downloads.
+replace_sha "x86_64-linux" "$(fetch_driver_arch "$DRIVER_VERSION" "linux")"
+replace_sha "x86_64-darwin" "$(fetch_driver_arch "$DRIVER_VERSION" "mac")"
+replace_sha "aarch64-linux" "$(fetch_driver_arch "$DRIVER_VERSION" "linux-arm64")"
+replace_sha "aarch64-darwin" "$(fetch_driver_arch "$DRIVER_VERSION" "mac-arm64")"
+
+# Update the version stamps.
+sed -i "s/driverVersion = \"[^\$]*\"/driverVersion = \"$DRIVER_VERSION\"/" "$NIX_FILE"
+update-source-version playwright "$TARGET_VERSION" --rev="v$TARGET_VERSION"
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
index dbdaba232b4b..be298459531b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6342,6 +6342,10 @@ in {
 
   pkuseg = callPackage ../development/python-modules/pkuseg { };
 
+  playwright = callPackage ../development/python-modules/playwright {
+    inherit (pkgs) jq;
+  };
+
   pmsensor = callPackage ../development/python-modules/pmsensor { };
 
   ppdeep = callPackage ../development/python-modules/ppdeep { };
