From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libsForQt5.qwt6_1: init at 6.1.6
Date: Tue, 22 Mar 2022 21:29:11 +0000
Message-ID: <165335.patch.45134bb91269@nixpkgs.nixlore.dev>
In-Reply-To: <165335@nixpkgs.nixlore.dev>
References: <165335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165335/commits/45134bb912698266b3b86da012b30d7c328220a4
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qwt/6_1.nix | 31 ++++++++++++++++++++++++++
 pkgs/top-level/qt5-packages.nix        |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/qwt/6_1.nix

diff --git a/pkgs/development/libraries/qwt/6_1.nix b/pkgs/development/libraries/qwt/6_1.nix
new file mode 100644
index 000000000000..4e3a179e7520
--- /dev/null
+++ b/pkgs/development/libraries/qwt/6_1.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchurl, qtbase, qtsvg, qttools, qmake }:
+
+stdenv.mkDerivation rec {
+  pname = "qwt";
+  version = "6.1.6";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/qwt/qwt-${version}.tar.bz2";
+    sha256 = "sha256-mUYNMcEV7kEXsBddiF9HwsWQ14QgbwmBXcBY++Xt4fY=";
+  };
+
+  propagatedBuildInputs = [ qtbase qtsvg qttools ];
+  nativeBuildInputs = [ qmake ];
+
+  postPatch = ''
+    sed -e "s|QWT_INSTALL_PREFIX.*=.*|QWT_INSTALL_PREFIX = $out|g" -i qwtconfig.pri
+  '';
+
+  qmakeFlags = [ "-after doc.path=$out/share/doc/qwt-${version}" ];
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    description = "Qt widgets for technical applications";
+    homepage = "http://qwt.sourceforge.net/";
+    # LGPL 2.1 plus a few exceptions (more liberal)
+    license = licenses.qwt;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.bjornfor ];
+  };
+}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index bab473bd8a0c..ce748d6334a8 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -212,6 +212,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   qwt = callPackage ../development/libraries/qwt/6.nix { };
 
+  qwt6_1 = callPackage ../development/libraries/qwt/6_1.nix { };
+
   soqt = callPackage ../development/libraries/soqt { };
 
   telepathy = callPackage ../development/libraries/telepathy/qt { };
