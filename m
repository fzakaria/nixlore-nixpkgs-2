From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] php82Extensions.tideways: init at 5.5.18
Date: Mon, 15 May 2023 19:23:44 +0000
Message-ID: <232079.patch.7d426a54a109@nixpkgs.nixlore.dev>
In-Reply-To: <232079@nixpkgs.nixlore.dev>
References: <232079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232079/commits/7d426a54a109f256ac0094051fd6b956a7953484
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/tideways/cli.nix  | 50 ++++++++--------
 .../tools/misc/tideways/daemon.nix            | 42 +++++++-------
 .../tools/misc/tideways/php-probe.nix         | 57 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  2 +
 4 files changed, 105 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/development/tools/misc/tideways/php-probe.nix

diff --git a/pkgs/development/tools/misc/tideways/cli.nix b/pkgs/development/tools/misc/tideways/cli.nix
index 9718b398ba3e..cde0b725a340 100644
--- a/pkgs/development/tools/misc/tideways/cli.nix
+++ b/pkgs/development/tools/misc/tideways/cli.nix
@@ -3,11 +3,32 @@
 , fetchurl
 }:
 
-stdenvNoCC.mkDerivation rec {
-  pname = "tideways-cli";
+let
   version = "1.0.6";
+  sources = {
+    "x86_64-linux" = fetchurl {
+      url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${version}/tideways-cli_linux_amd64-${version}.tar.gz";
+      hash = "sha256-ZCYR4ewzsgV5SonpdCrk+qcFNRPt+GDXHAmvJxsCUxI=";
+    };
+    "aarch64-linux" = fetchurl {
+      url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${version}/tideways-cli_linux_arm64-${version}.tar.gz";
+      hash = "sha256-Ru87Iwwaqv3lLtyRYV7RZFlCrnguNbpMqQQYvKLeO7E=";
+    };
+    "x86_64-darwin" = fetchurl {
+      url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${version}/tideways-cli_macos_amd64-${version}.tar.gz";
+      hash = "sha256-92kj2sSzChgmzpA1ZzHLAl31jACddBnOId2sJ5A8E9w=";
+    };
+    "aarch64-darwin" = fetchurl {
+      url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${version}/tideways-cli_macos_arm64-${version}.tar.gz";
+      hash = "sha256-cAjAzKAZIv92SGsgwOkoTt6tA3W93B4pDHnwTEGWt1A=";
+    };
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tideways-cli";
+  inherit version;
 
-  src = passthru.sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported platform for tideways-cli: ${stdenvNoCC.hostPlatform.system}");
+  src = sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported platform for tideways-cli: ${stdenvNoCC.hostPlatform.system}");
 
   installPhase = ''
     runHook preInstall
@@ -19,27 +40,6 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru = {
-    sources = {
-      "x86_64-linux" = fetchurl {
-        url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${version}/tideways-cli_linux_amd64-${version}.tar.gz";
-        hash = "sha256-ZCYR4ewzsgV5SonpdCrk+qcFNRPt+GDXHAmvJxsCUxI=";
-      };
-      "aarch64-linux" = fetchurl {
-        url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${version}/tideways-cli_linux_arm64-${version}.tar.gz";
-        hash = "sha256-Ru87Iwwaqv3lLtyRYV7RZFlCrnguNbpMqQQYvKLeO7E=";
-      };
-      "x86_64-darwin" = fetchurl {
-        url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${version}/tideways-cli_macos_amd64-${version}.tar.gz";
-        hash = "sha256-92kj2sSzChgmzpA1ZzHLAl31jACddBnOId2sJ5A8E9w=";
-      };
-      "aarch64-darwin" = fetchurl {
-        url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${version}/tideways-cli_macos_arm64-${version}.tar.gz";
-        hash = "sha256-cAjAzKAZIv92SGsgwOkoTt6tA3W93B4pDHnwTEGWt1A=";
-      };
-    };
-  };
-
   meta = with lib; {
     description = "Tideways Profiler CLI";
     homepage = "https://tideways.com/";
@@ -48,4 +48,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = with maintainers; [ shyim ];
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
-}
+})
diff --git a/pkgs/development/tools/misc/tideways/daemon.nix b/pkgs/development/tools/misc/tideways/daemon.nix
index 9bff2f85808e..fca988ce95c2 100644
--- a/pkgs/development/tools/misc/tideways/daemon.nix
+++ b/pkgs/development/tools/misc/tideways/daemon.nix
@@ -3,11 +3,28 @@
 , fetchurl
 }:
 
-stdenvNoCC.mkDerivation rec {
-  pname = "tideways-daemon";
+let
   version = "1.8.28";
+  sources = {
+    "x86_64-linux" = fetchurl {
+      url = "https://s3-eu-west-1.amazonaws.com/tideways/daemon/${version}/tideways-daemon_linux_amd64-${version}.tar.gz";
+      hash = "sha256-t84FP09LqmZbaJF4Jbd9bzcXt2G9uhY/ITeV5F3TWCY=";
+    };
+    "aarch64-linux" = fetchurl {
+      url = "https://s3-eu-west-1.amazonaws.com/tideways/daemon/${version}/tideways-daemon_linux_aarch64-${version}.tar.gz";
+      hash = "sha256-gMn9wXg2s8lFkhgDbajbCDvlIDwB0Sz1PcS/KOIzE28=";
+    };
+    "aarch64-darwin" = fetchurl {
+      url = "https://s3-eu-west-1.amazonaws.com/tideways/daemon/${version}/tideways-daemon_macos_arm64-${version}.tar.gz";
+      hash = "sha256-p+WKdBG1K3apeXfSqnpd2yGj87MWVTd5oJoFTIZAGL8=";
+    };
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tideways-daemon";
+  inherit version;
 
-  src = passthru.sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported platform for tideways-daemon: ${stdenvNoCC.hostPlatform.system}");
+  src = sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported platform for tideways-daemon: ${stdenvNoCC.hostPlatform.system}");
 
   installPhase = ''
     runHook preInstall
@@ -19,23 +36,6 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru = {
-    sources = {
-      "x86_64-linux" = fetchurl {
-        url = "https://s3-eu-west-1.amazonaws.com/tideways/daemon/${version}/tideways-daemon_linux_amd64-${version}.tar.gz";
-        hash = "sha256-t84FP09LqmZbaJF4Jbd9bzcXt2G9uhY/ITeV5F3TWCY=";
-      };
-      "aarch64-linux" = fetchurl {
-        url = "https://s3-eu-west-1.amazonaws.com/tideways/daemon/${version}/tideways-daemon_linux_aarch64-${version}.tar.gz";
-        hash = "sha256-gMn9wXg2s8lFkhgDbajbCDvlIDwB0Sz1PcS/KOIzE28=";
-      };
-      "aarch64-darwin" = fetchurl {
-        url = "https://s3-eu-west-1.amazonaws.com/tideways/daemon/${version}/tideways-daemon_macos_arm64-${version}.tar.gz";
-        hash = "sha256-p+WKdBG1K3apeXfSqnpd2yGj87MWVTd5oJoFTIZAGL8=";
-      };
-    };
-  };
-
   meta = with lib; {
     description = "Tideways Profiler daemon";
     homepage = "https://tideways.com/";
@@ -44,4 +44,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = with maintainers; [ shyim ];
     platforms = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];
   };
-}
+})
diff --git a/pkgs/development/tools/misc/tideways/php-probe.nix b/pkgs/development/tools/misc/tideways/php-probe.nix
new file mode 100644
index 000000000000..c034d2a6a98a
--- /dev/null
+++ b/pkgs/development/tools/misc/tideways/php-probe.nix
@@ -0,0 +1,57 @@
+{ stdenvNoCC
+, lib
+, fetchurl
+, autoPatchelfHook
+, php
+}:
+
+let
+  soFile = {
+    "8.0" = "tideways-php-8.0.so";
+    "8.1" = "tideways-php-8.1.so";
+    "8.2" = "tideways-php-8.2.so";
+  }.${lib.versions.majorMinor php.version} or (throw "Unsupported PHP version.");
+  version = "5.5.18";
+  sources = {
+    "x86_64-linux" = fetchurl {
+      url = "https://s3-eu-west-1.amazonaws.com/tideways/extension/${version}/tideways-php-${version}-x86_64.tar.gz";
+      hash = "sha256-ZKx9sVaz+XFz8fYRgYXXg6ggwfjT7LqrFaSQuSaPLSw=";
+    };
+    "aarch64-linux" = fetchurl {
+      url = "https://s3-eu-west-1.amazonaws.com/tideways/extension/${version}/tideways-php-${version}-arm64.tar.gz";
+      hash = "sha256-dX9fSUM0DIAIr1EITsRPx2GZ8zmGSaGn+IZqSQWn66M=";
+    };
+    "aarch64-darwin" = fetchurl {
+      url = "https://s3-eu-west-1.amazonaws.com/tideways/extension/${version}/tideways-php-${version}-macos-arm.tar.gz";
+      hash = "sha256-cDYkd1aP047bwBeJeEgbb+7QSwuNNGZ7d+8BTdMDMBA=";
+    };
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tideways-php";
+  extensionName = "tideways";
+  inherit version;
+
+  src = sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported platform for tideways-cli: ${stdenvNoCC.hostPlatform.system}");
+
+  nativeBuildInputs = lib.optionals stdenvNoCC.isLinux [
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D ${soFile} $out/lib/php/extensions/tideways.so
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Tideways PHP Probe";
+    homepage = "https://tideways.com/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ shyim ];
+    platforms = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];
+  };
+})
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index af4f288bb7e7..2a9f062b14b6 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -292,6 +292,8 @@ lib.makeScope pkgs.newScope (self: with self; {
 
     swoole = callPackage ../development/php-packages/swoole { };
 
+    tideways = pkgs.callPackage ../development/tools/misc/tideways/php-probe.nix { inherit php; };
+
     xdebug = callPackage ../development/php-packages/xdebug { };
 
     yaml = callPackage ../development/php-packages/yaml { };
