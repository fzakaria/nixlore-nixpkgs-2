From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minipro-updater: init at 2022-03-04
Date: Tue, 18 Jul 2023 20:18:54 +0000
Message-ID: <244215.patch.1cdfab1e9582@nixpkgs.nixlore.dev>
In-Reply-To: <244215@nixpkgs.nixlore.dev>
References: <244215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244215/commits/1cdfab1e9582ada29f2ee9006aea5509229ed083
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/minipro-updater/default.nix | 43 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/misc/minipro-updater/default.nix

diff --git a/pkgs/tools/misc/minipro-updater/default.nix b/pkgs/tools/misc/minipro-updater/default.nix
new file mode 100644
index 000000000000..3c37da5dcefb
--- /dev/null
+++ b/pkgs/tools/misc/minipro-updater/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, qmake
+, wrapQtAppsHook
+, libusb1
+}:
+
+stdenv.mkDerivation rec {
+  pname = "minipro-updater";
+  version = "2022-03-04";
+
+  src = fetchFromGitHub {
+    owner = "radiomanV";
+    repo = "TL866";
+    rev = "7d9a3c601e602c082f5bd60319e19817d60d553e";
+    sha256 = "sha256-1hg1dQhNQockLFougSdzd0bBrgD7wOEYLh8W/iHltIo=";
+  };
+
+  sourceRoot = "source/TL866_Updater/QT";
+
+  nativeBuildInputs = [ qmake wrapQtAppsHook ];
+  buildInputs = [ libusb1 ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 TL866_Updater -t $out/bin
+    mkdir -p $out/lib/udev/rules.d
+    cp ../../udev/60-minipro.rules $out/lib/udev/rules.d
+    cp ../../udev/61-minipro-plugdev.rules $out/lib/udev/rules.d
+    cp ../../udev/61-minipro-uaccess.rules $out/lib/udev/rules.d
+
+    runHook postInstall
+    '';
+
+  meta = with lib; {
+    homepage = "https://github.com/radiomanV/TL866";
+    description = "An open source program for updating the MiniPRO TL866xx programmer";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.luz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aab96ffb2ac2..6bf2346e46ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9691,6 +9691,8 @@ with pkgs;
 
   minipro = callPackage ../tools/misc/minipro { };
 
+  minipro-updater = libsForQt5.callPackage ../tools/misc/minipro-updater { };
+
   minisign = callPackage ../tools/security/minisign { };
 
   ministat = callPackage ../tools/misc/ministat { };
