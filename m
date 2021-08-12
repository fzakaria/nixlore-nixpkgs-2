From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playwright: init at 1.13.1
Date: Thu, 12 Aug 2021 20:51:45 +0000
Message-ID: <133672.patch.4339ebcc8550@nixpkgs.nixlore.dev>
In-Reply-To: <133672@nixpkgs.nixlore.dev>
References: <133672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133672/commits/4339ebcc8550ed9477d1d5f3052ac4964b1d07a6
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/google-chrome/default.nix        |  6 +-
 pkgs/development/web/playwright/default.nix   | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 63 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/web/playwright/default.nix

diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
index 61d304becfd8..520769d67d77 100644
--- a/pkgs/applications/networking/browsers/google-chrome/default.nix
+++ b/pkgs/applications/networking/browsers/google-chrome/default.nix
@@ -75,7 +75,7 @@ let
 
   suffix = if channel != "stable" then "-" + channel else "";
 
-in stdenv.mkDerivation {
+in stdenv.mkDerivation rec {
   inherit version;
 
   name = "google-chrome${suffix}-${version}";
@@ -152,6 +152,10 @@ in stdenv.mkDerivation {
     done
   '';
 
+  passthru = {
+    inherit rpath binpath;
+  };
+
   meta = {
     description = "A freeware web browser developed by Google";
     homepage = "https://www.google.com/chrome/browser/";
diff --git a/pkgs/development/web/playwright/default.nix b/pkgs/development/web/playwright/default.nix
new file mode 100644
index 000000000000..80732e51968d
--- /dev/null
+++ b/pkgs/development/web/playwright/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenv
+, fetchurl
+, unzip
+, patchelf
+, google-chrome-dev
+, makeWrapper
+}:
+
+# Get rev from
+# https://github.com/microsoft/playwright/blob/v1.13.1/browsers.json
+let
+  chromium-rev = "901522";
+  firefox-rev = "1278";
+in
+
+stdenv.mkDerivation rec {
+  version = "1.13.1";
+  pname = "playwright";
+
+  src = fetchurl {
+    url = "https://playwright.azureedge.net/builds/chromium/${chromium-rev}/chromium-linux.zip";
+    sha256 = "0q2jaf6nc8x3qq19x44dp0r9yg8f0i4k1z4hsqb4c693jm33krac";
+  };
+
+  nativeBuildInputs = [ patchelf makeWrapper unzip ];
+
+  rpath = google-chrome-dev.rpath;
+  binpath = google-chrome-dev.binpath;
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    mkdir -p $out/share/google/chrome
+    cp -r * $out/share/google/chrome
+
+    appname=chrome
+    exe=$out/bin/chromium-playwright
+
+    makeWrapper "$out/share/google/$appname/$appname" "$exe" \
+      --prefix LD_LIBRARY_PATH : "$rpath" \
+      --prefix PATH            : "$binpath"
+
+    for elf in $out/share/google/$appname/{chrome,chrome_sandbox,crashpad_handler,nacl_helper}; do
+      patchelf --set-rpath $rpath $elf
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $elf
+    done
+  '';
+
+  meta = with lib; {
+    description = "Node.js library to automate Chromium, Firefox and WebKit with a single API";
+    homepage = "https://playwright.dev/";
+    license = licenses.epl20;
+    maintainers = [ maintainers.jlesquembre ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5af6ed97f140..76161f599943 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3215,6 +3215,8 @@ with pkgs;
 
   playerctl = callPackage ../tools/audio/playerctl { };
 
+  playwright-chromium = callPackage ../development/web/playwright { };
+
   pn = callPackage ../tools/text/pn { };
 
   poweralertd = callPackage ../tools/misc/poweralertd { };
