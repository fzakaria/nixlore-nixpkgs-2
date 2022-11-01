From: =?utf-8?q?Jakub_Soko=C5=82owski?= <jakub@status.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxdeployqt: init at 20220821, 5fa79fa1
Date: Tue, 01 Nov 2022 10:39:16 +0000
Message-ID: <198922.patch.966f0bb6a4a5@nixpkgs.nixlore.dev>
In-Reply-To: <198922@nixpkgs.nixlore.dev>
References: <198922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198922/commits/966f0bb6a4a554f6045a5ce266caf3533b358b03
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes Linux applications self-contained by copying in the libraries and
plugins that the application uses, and optionally generates an AppImage.
Can be used for Qt and other applications.

Signed-off-by: Jakub Sokołowski <jakub@status.im>
---
 .../tools/linuxdeployqt/default.nix           | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/tools/linuxdeployqt/default.nix

diff --git a/pkgs/development/tools/linuxdeployqt/default.nix b/pkgs/development/tools/linuxdeployqt/default.nix
new file mode 100644
index 000000000000..7b3f78c9494f
--- /dev/null
+++ b/pkgs/development/tools/linuxdeployqt/default.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv, fetchFromGitHub, cmake, qtbase }:
+
+# WARNING: Supported only for use with glibc version 2.27 or older.
+# In order to use it with newer glibc you can use the following flags:
+# -unsupported-allow-new-glibc and -unsupported-bundle-everything
+# https://github.com/probonopd/linuxdeployqt/issues/340
+stdenv.mkDerivation rec {
+  pname = "linuxdeployqt";
+  version = "20220821";
+  commit = "5fa79fa1df0788b45ed04963d7478d4e68fda2f8c";
+  name = "${pname}-${version}-${lib.substring 0 8 commit}";
+
+  src = fetchFromGitHub {
+    owner = "probonopd";
+    repo = "linuxdeployqt";
+    rev = commit;
+    sha256 = "sha256-HNReONrdDnJf+s48m/vxmrkuba+1KmRwYTjtj+QKioo=";
+  };
+
+  cmakeFlags = [
+    "-DGIT_COMMIT=${commit}"
+    "-DGIT_TAG_NAME=${version}"
+  ];
+
+  TRAVIS_BUILD_NUMBER = version;
+
+  dontWrapQtApps = true;
+
+  buildInputs = [ qtbase ];
+  nativeBuildInputs = [ cmake ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp tools/linuxdeployqt/linuxdeployqt $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Tool for bundling QT AppImages";
+    longDescription = ''
+      Makes Linux applications self-contained by copying in the libraries and
+      plugins that the application uses, and optionally generates an AppImage.
+      Can be used for Qt and other applications.
+    '';
+    homepage = "https://github.com/probonopd/linuxdeployqt";
+    license = with licenses; [ gpl3 lgpl3 ];
+    maintainers = with maintainers; [ jakubgs ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 550cbd3a9ddb..b95c5d311932 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1365,6 +1365,8 @@ with pkgs;
 
   license-generator = callPackage ../tools/misc/license-generator { };
 
+  linuxdeployqt = libsForQt5.callPackage ../development/tools/linuxdeployqt { };
+
   linux-router = callPackage ../tools/networking/linux-router { };
 
   linux-router-without-wifi = linux-router.override { useWifiDependencies = false; };
