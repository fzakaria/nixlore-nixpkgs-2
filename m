From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tideways-daemon: init at 1.8.28
Date: Mon, 15 May 2023 19:23:42 +0000
Message-ID: <232079.patch.84f7000aa738@nixpkgs.nixlore.dev>
In-Reply-To: <232079@nixpkgs.nixlore.dev>
References: <232079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232079/commits/84f7000aa7387491ef5b5c446f0eca6b4c97aac5
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/tideways/daemon.nix            | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/tools/misc/tideways/daemon.nix

diff --git a/pkgs/development/tools/misc/tideways/daemon.nix b/pkgs/development/tools/misc/tideways/daemon.nix
new file mode 100644
index 000000000000..9bff2f85808e
--- /dev/null
+++ b/pkgs/development/tools/misc/tideways/daemon.nix
@@ -0,0 +1,47 @@
+{ stdenvNoCC
+, lib
+, fetchurl
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "tideways-daemon";
+  version = "1.8.28";
+
+  src = passthru.sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported platform for tideways-daemon: ${stdenvNoCC.hostPlatform.system}");
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp tideways-daemon $out/bin/tideways-daemon
+    chmod +x $out/bin/tideways-daemon
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    sources = {
+      "x86_64-linux" = fetchurl {
+        url = "https://s3-eu-west-1.amazonaws.com/tideways/daemon/${version}/tideways-daemon_linux_amd64-${version}.tar.gz";
+        hash = "sha256-t84FP09LqmZbaJF4Jbd9bzcXt2G9uhY/ITeV5F3TWCY=";
+      };
+      "aarch64-linux" = fetchurl {
+        url = "https://s3-eu-west-1.amazonaws.com/tideways/daemon/${version}/tideways-daemon_linux_aarch64-${version}.tar.gz";
+        hash = "sha256-gMn9wXg2s8lFkhgDbajbCDvlIDwB0Sz1PcS/KOIzE28=";
+      };
+      "aarch64-darwin" = fetchurl {
+        url = "https://s3-eu-west-1.amazonaws.com/tideways/daemon/${version}/tideways-daemon_macos_arm64-${version}.tar.gz";
+        hash = "sha256-p+WKdBG1K3apeXfSqnpd2yGj87MWVTd5oJoFTIZAGL8=";
+      };
+    };
+  };
+
+  meta = with lib; {
+    description = "Tideways Profiler daemon";
+    homepage = "https://tideways.com/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ shyim ];
+    platforms = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8eea39db3800..26514243f36c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19261,6 +19261,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  tideways-daemon = callPackage ../development/tools/misc/tideways/daemon.nix { };
+
   tcptrack = callPackage ../development/tools/misc/tcptrack { };
 
   teensyduino = arduino-core.override { withGui = true; withTeensyduino = true; };
