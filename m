From: "Serge Bazanski" <q3k@q3k.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tiltfive-driver,tiltfive-control-panel,tiltfive-sdk: init at 1.3.2
Date: Thu, 08 Jun 2023 16:36:56 +0000
Message-ID: <236695.patch.302d6799455d@nixpkgs.nixlore.dev>
In-Reply-To: <236695@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695/commits/302d6799455d58e0c9b3dab8ab4a932a258a15c9
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tiltfive/control-panel.nix | 67 +++++++++++++++++++++++++++
 pkgs/games/tiltfive/driver.nix        | 57 +++++++++++++++++++++++
 pkgs/games/tiltfive/sdk.nix           | 45 ++++++++++++++++++
 pkgs/games/tiltfive/srcs.nix          | 14 ++++++
 pkgs/top-level/all-packages.nix       |  6 +++
 5 files changed, 189 insertions(+)
 create mode 100644 pkgs/games/tiltfive/control-panel.nix
 create mode 100644 pkgs/games/tiltfive/driver.nix
 create mode 100644 pkgs/games/tiltfive/sdk.nix
 create mode 100644 pkgs/games/tiltfive/srcs.nix

diff --git a/pkgs/games/tiltfive/control-panel.nix b/pkgs/games/tiltfive/control-panel.nix
new file mode 100644
index 000000000000..bc071158bf06
--- /dev/null
+++ b/pkgs/games/tiltfive/control-panel.nix
@@ -0,0 +1,67 @@
+{ stdenv
+, lib
+, autoPatchelfHook
+, fetchurl
+, nixosTests
+, gtk3
+, glfw
+}:
+
+let srcs = import ./srcs.nix { inherit fetchurl; }; in
+stdenv.mkDerivation rec {
+  pname = "tiltfive-control-panel";
+  version = srcs.version;
+  src = srcs.driver;
+
+  buildInputs = [
+    gtk3 glfw
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cd tiltfive-control-panel_${version}_amd64/files/
+
+    dest=$out/opt/tiltfive/control-panel
+    pushd opt/tiltfive/control-panel
+
+    mkdir -p $dest/data
+    cp -r data/* $dest/data/
+
+    mkdir -p $dest/lib
+    install -Dm755 lib/* $dest/lib/
+
+    install -Dm755 control_panel $dest/
+
+
+    popd
+
+    mkdir -p $out/share/applications
+    install -Dm644 usr/share/applications/${pname}.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace '/opt/tiltfive/control-panel/' "$dest/"
+
+    mkdir -p $out/bin
+    ln -s $dest/control_panel $out/bin/${pname}
+
+    cp opt/tiltfive/LICENSE* $out/
+
+    runHook postInstall
+  '';
+
+  passthru.tests.tiltfive = nixosTests.tiltfive;
+
+  meta = with lib; {
+    description = "Tilt Five™ Glasses control panel";
+    homepage = "https://docs.tiltfive.com/index.html";
+    # Non-redistributable. See: LICENSE.control-panel.txt, 2.1.2.
+    license = with licenses; unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ q3k ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/games/tiltfive/driver.nix b/pkgs/games/tiltfive/driver.nix
new file mode 100644
index 000000000000..349d3dac81d2
--- /dev/null
+++ b/pkgs/games/tiltfive/driver.nix
@@ -0,0 +1,57 @@
+{ stdenv
+, lib
+, autoPatchelfHook
+, fetchurl
+, nixosTests
+
+, glfw
+, udev
+}:
+
+let srcs = import ./srcs.nix { inherit fetchurl; }; in
+stdenv.mkDerivation {
+  pname = "tiltfive-driver";
+  version = srcs.version;
+
+  srcs = srcs.driver;
+
+  buildInputs = [
+    glfw
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  runtimeDependencies = [
+    udev
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cd tiltfive-service_${srcs.version}_amd64/files/
+
+    mkdir -p $out/bin
+    install -Dm755 opt/tiltfive/bin/* -t $out/bin/
+
+    mkdir -p $out/var/opt/tiltfive/firmware/
+    install -Dm644 var/opt/tiltfive/firmware/* -t $out/var/opt/tiltfive/firmware/
+
+    cp opt/tiltfive/LICENSE* $out/
+
+    runHook postInstall
+  '';
+
+  passthru.tests.tiltfive = nixosTests.tiltfive;
+
+  meta = with lib; {
+    description = "Tilt Five™ Glasses driver / userspace service";
+    homepage = "https://docs.tiltfive.com/index.html";
+    # Non-redistributable. See: LICENSE.service.txt, 2.1.2.
+    license = with licenses; unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ q3k ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/games/tiltfive/sdk.nix b/pkgs/games/tiltfive/sdk.nix
new file mode 100644
index 000000000000..f0bf732e5daa
--- /dev/null
+++ b/pkgs/games/tiltfive/sdk.nix
@@ -0,0 +1,45 @@
+{ stdenv
+, lib
+, autoPatchelfHook
+, fetchurl
+, glfw
+}:
+
+let srcs = import ./srcs.nix { inherit fetchurl; }; in
+stdenv.mkDerivation {
+  pname = "tiltfive-sdk";
+  version = srcs.version;
+
+  srcs = srcs.sdk;
+
+  buildInputs = [
+    glfw
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+
+    cp -rv * $out/
+
+    chmod 755 $out/Native/lib/linux/x86_64/libTiltFiveNative.so
+    chmod 755 $out/Utils/Linux/gameboard_transform
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Tilt Five™ Glasses SDK";
+    homepage = "https://docs.tiltfive.com/index.html";
+    # Non-redistributable. See: license_sdk_en.txt, 2.1.2.
+    license = with licenses; unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ q3k ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/games/tiltfive/srcs.nix b/pkgs/games/tiltfive/srcs.nix
new file mode 100644
index 000000000000..66ea7fc0cea7
--- /dev/null
+++ b/pkgs/games/tiltfive/srcs.nix
@@ -0,0 +1,14 @@
+{ fetchurl }:
+rec {
+  version = "1.3.2";
+
+  driver = fetchurl {
+    url = "https://files.tiltfive.com/tiltfive_driver_${version}_amd64.unpacked_debs.tar.xz";
+    sha256 = "sha256-MWxKqFEM6Q3gf8ik6OZk2aSFe6piTGljPOLpstJh0vA=";
+  };
+
+  sdk = fetchurl {
+    url = "https://files.tiltfive.com/tiltfive_sdk_${version}.tar.xz";
+    sha256 = "sha256-LC3DxOOHulgYO266LdHfAS6kiOzcnG7fEON4SJkMQlU=";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e78a7e4b30fc..5bd8fa4c14c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37317,6 +37317,12 @@ with pkgs;
 
   tibia = pkgsi686Linux.callPackage ../games/tibia { };
 
+  tiltfive-driver = callPackage ../games/tiltfive/driver.nix { };
+
+  tiltfive-control-panel = callPackage ../games/tiltfive/control-panel.nix { };
+
+  tiltfive-sdk = callPackage ../games/tiltfive/sdk.nix { };
+
   tintin = callPackage ../games/tintin { };
 
   tinyfugue = callPackage ../games/tinyfugue { };
