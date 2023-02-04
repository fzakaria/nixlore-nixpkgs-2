From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flaresolverr: init at 3.0.2
Date: Sat, 04 Feb 2023 15:46:49 +0000
Message-ID: <214563.patch.4f755346aa67@nixpkgs.nixlore.dev>
In-Reply-To: <214563@nixpkgs.nixlore.dev>
References: <214563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214563/commits/4f755346aa67344b59727d935faf3643f6342ea0
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flaresolverr/chromedriver_path.patch      | 41 +++++++++++++++
 pkgs/servers/flaresolverr/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 93 insertions(+)
 create mode 100644 pkgs/servers/flaresolverr/chromedriver_path.patch
 create mode 100644 pkgs/servers/flaresolverr/default.nix

diff --git a/pkgs/servers/flaresolverr/chromedriver_path.patch b/pkgs/servers/flaresolverr/chromedriver_path.patch
new file mode 100644
index 000000000000..762c75c9d37c
--- /dev/null
+++ b/pkgs/servers/flaresolverr/chromedriver_path.patch
@@ -0,0 +1,41 @@
+diff --git a/src/utils.py b/src/utils.py
+index ceff7ec..a65dc17 100644
+--- a/src/utils.py
++++ b/src/utils.py
+@@ -56,35 +56,8 @@ def get_webdriver() -> WebDriver:
+         else:
+             start_xvfb_display()
+ 
+-    # if we are inside the Docker container, we avoid downloading the driver
+-    driver_exe_path = None
+-    version_main = None
+-    if os.path.exists("/app/chromedriver"):
+-        # running inside Docker
+-        driver_exe_path = "/app/chromedriver"
+-    else:
+-        version_main = get_chrome_major_version()
+-        if PATCHED_DRIVER_PATH is not None:
+-            driver_exe_path = PATCHED_DRIVER_PATH
+-
+-    # downloads and patches the chromedriver
+-    # if we don't set driver_executable_path it downloads, patches, and deletes the driver each time
+-    driver = uc.Chrome(options=options, driver_executable_path=driver_exe_path, version_main=version_main,
++    driver = uc.Chrome(options=options, driver_executable_path="NIX_STORE_DRIVER_PATH",
+                        windows_headless=windows_headless)
+-
+-    # save the patched driver to avoid re-downloads
+-    if driver_exe_path is None:
+-        PATCHED_DRIVER_PATH = os.path.join(driver.patcher.data_path, driver.patcher.exe_name)
+-        shutil.copy(driver.patcher.executable_path, PATCHED_DRIVER_PATH)
+-
+-    # selenium vanilla
+-    # options = webdriver.ChromeOptions()
+-    # options.add_argument('--no-sandbox')
+-    # options.add_argument('--window-size=1920,1080')
+-    # options.add_argument('--disable-setuid-sandbox')
+-    # options.add_argument('--disable-dev-shm-usage')
+-    # driver = webdriver.Chrome(options=options)
+-
+     return driver
+ 
+ 
diff --git a/pkgs/servers/flaresolverr/default.nix b/pkgs/servers/flaresolverr/default.nix
new file mode 100644
index 000000000000..40b12dd91c52
--- /dev/null
+++ b/pkgs/servers/flaresolverr/default.nix
@@ -0,0 +1,50 @@
+{ lib, stdenv, python3, chromium, xvfb-run, xorgserver, makeWrapper, chromedriver, fetchFromGitHub }:
+
+let
+  python_env = python3.withPackages
+    (p: with p; [ bottle waitress selenium func-timeout requests websockets xvfbwrapper webtest ]);
+in
+stdenv.mkDerivation rec {
+  pname = "flaresolverr";
+  version = "3.0.2";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-zpeJf1CaQ4bsncZz44sH+tFKddYrZf7YdNYL50d9GA4=";
+  };
+
+  buildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ chromedriver ];
+  patches = [ ./chromedriver_path.patch ];
+
+  postPatch = ''
+    substituteInPlace src/utils.py \
+    --replace "NIX_STORE_DRIVER_PATH" "${chromedriver}/bin/chromedriver"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share
+    cp -r src $out/share
+    cp package.json $out/share
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${python_env}/bin/python $out/bin/flaresolverr \
+      --prefix PATH : ${lib.makeBinPath [ chromium xvfb-run xorgserver chromedriver ]} \
+      --add-flags $out/share/src/flaresolverr.py \
+      --chdir $out/share/
+  '';
+
+  meta = with lib; {
+    description = "Proxy server to bypass Cloudflare protection";
+    homepage = "https://github.com/FlareSolverr/FlareSolverr";
+    license = licenses.mit;
+    maintainers = with maintainers; [ julienmalka ];
+    # Flaresolverr will not run without chromedriver and xvfb-run
+    platforms = lib.intersectLists chromedriver.meta.platforms xvfb-run.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6680a09a7c9..e5b3104c7097 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3154,6 +3154,8 @@ with pkgs;
 
   fitnesstrax = callPackage ../applications/misc/fitnesstrax { };
 
+  flaresolverr = callPackage ../servers/flaresolverr { };
+
   flavours = callPackage ../applications/misc/flavours { };
 
   flirc = libsForQt5.callPackage ../applications/video/flirc { };
