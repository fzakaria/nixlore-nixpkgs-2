From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <stan.pitucha@envato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cameracontroller: init at 1.4.0
Date: Sat, 30 Jul 2022 05:18:02 +0000
Message-ID: <183902.patch.d7fdc8e28b5f@nixpkgs.nixlore.dev>
In-Reply-To: <183902@nixpkgs.nixlore.dev>
References: <183902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183902/commits/d7fdc8e28b5ffb81198e3346538ef798b2c8a76a
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/cameracontroller/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/video/cameracontroller/default.nix

diff --git a/pkgs/applications/video/cameracontroller/default.nix b/pkgs/applications/video/cameracontroller/default.nix
new file mode 100644
index 000000000000..12908da2eea6
--- /dev/null
+++ b/pkgs/applications/video/cameracontroller/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchurl
+, unzip
+, makeWrapper
+, nix-update-script
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cameracontroller";
+  version = "1.4.0";
+
+  # TODO move to building from source if swift becomes unbroken one day
+  src = fetchurl {
+    url = "https://github.com/Itaybre/CameraController/releases/download/v${version}/CameraController.zip";
+    hash = "sha256-ikbcsgqNiJjUxHVA9jbpkMo+NAHA/wYgQ+/lzDPTndo";
+  };
+
+  nativeBuildInputs = [ unzip makeWrapper ];
+
+  doBuild = false;
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+    install -d $out/Applications/CameraController.app/
+    cp -r Contents $out/Applications/CameraController.app/
+    install -d $out/bin/
+    makeWrapper $out/Applications/CameraController.app/Contents/MacOS/CameraController $out/bin/CameraController
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { attrPath = pname; };
+
+  meta = with lib; {
+    description = "Control USB cameras from most manufacturers using a common interface";
+    homepage = "https://github.com/Itaybre/CameraController";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ viraptor ];
+    platform = platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 890e17724a87..b262dc7a02e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26199,6 +26199,8 @@ with pkgs;
 
   perkeep = callPackage ../applications/misc/perkeep { };
 
+  cameracontroller = callPackage ../applications/video/cameracontroller { };
+
   canto-curses = callPackage ../applications/networking/feedreaders/canto-curses { };
 
   canto-daemon = callPackage ../applications/networking/feedreaders/canto-daemon { };
