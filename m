From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tideways-cli: init at 1.0.6
Date: Mon, 15 May 2023 19:23:43 +0000
Message-ID: <232079.patch.aee5d48ed118@nixpkgs.nixlore.dev>
In-Reply-To: <232079@nixpkgs.nixlore.dev>
References: <232079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232079/commits/aee5d48ed11898f9d5901105faf666c06269fd99
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/tideways/cli.nix | 51 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/tools/misc/tideways/cli.nix

diff --git a/pkgs/development/tools/misc/tideways/cli.nix b/pkgs/development/tools/misc/tideways/cli.nix
new file mode 100644
index 000000000000..9718b398ba3e
--- /dev/null
+++ b/pkgs/development/tools/misc/tideways/cli.nix
@@ -0,0 +1,51 @@
+{ stdenvNoCC
+, lib
+, fetchurl
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "tideways-cli";
+  version = "1.0.6";
+
+  src = passthru.sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported platform for tideways-cli: ${stdenvNoCC.hostPlatform.system}");
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp tideways $out/bin/tideways
+    chmod +x $out/bin/tideways
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    sources = {
+      "x86_64-linux" = fetchurl {
+        url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${version}/tideways-cli_linux_amd64-${version}.tar.gz";
+        hash = "sha256-ZCYR4ewzsgV5SonpdCrk+qcFNRPt+GDXHAmvJxsCUxI=";
+      };
+      "aarch64-linux" = fetchurl {
+        url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${version}/tideways-cli_linux_arm64-${version}.tar.gz";
+        hash = "sha256-Ru87Iwwaqv3lLtyRYV7RZFlCrnguNbpMqQQYvKLeO7E=";
+      };
+      "x86_64-darwin" = fetchurl {
+        url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${version}/tideways-cli_macos_amd64-${version}.tar.gz";
+        hash = "sha256-92kj2sSzChgmzpA1ZzHLAl31jACddBnOId2sJ5A8E9w=";
+      };
+      "aarch64-darwin" = fetchurl {
+        url = "https://s3-eu-west-1.amazonaws.com/tideways/cli/${version}/tideways-cli_macos_arm64-${version}.tar.gz";
+        hash = "sha256-cAjAzKAZIv92SGsgwOkoTt6tA3W93B4pDHnwTEGWt1A=";
+      };
+    };
+  };
+
+  meta = with lib; {
+    description = "Tideways Profiler CLI";
+    homepage = "https://tideways.com/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ shyim ];
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26514243f36c..0c1c29227245 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19263,6 +19263,8 @@ with pkgs;
 
   tideways-daemon = callPackage ../development/tools/misc/tideways/daemon.nix { };
 
+  tideways-cli = callPackage ../development/tools/misc/tideways/cli.nix { };
+
   tcptrack = callPackage ../development/tools/misc/tcptrack { };
 
   teensyduino = arduino-core.override { withGui = true; withTeensyduino = true; };
