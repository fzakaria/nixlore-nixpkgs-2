From: "skykanin" <3789764+skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mindmaster: init at 7
Date: Tue, 09 Jun 2020 01:25:11 +0000
Message-ID: <89861.patch.c1cc50144677@nixpkgs.nixlore.dev>
In-Reply-To: <89861@nixpkgs.nixlore.dev>
References: <89861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89861/commits/c1cc5014467771da887ce577516a6b15e4ff768b
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mindmaster/default.nix | 89 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/applications/misc/mindmaster/default.nix

diff --git a/pkgs/applications/misc/mindmaster/default.nix b/pkgs/applications/misc/mindmaster/default.nix
new file mode 100644
index 000000000000..3d3cef6924c6
--- /dev/null
+++ b/pkgs/applications/misc/mindmaster/default.nix
@@ -0,0 +1,89 @@
+{ alsaLib
+, autoPatchelfHook
+, cups
+, dbus
+, dpkg
+, fetchurl
+, fontconfig
+, freetype
+, glib
+, lib
+, libglvnd
+, libsForQt5
+, libXcomposite
+, libXcursor
+, libXdamage
+, libXrandr
+, libXtst
+, libXi
+, nspr
+, nss
+, nssTools
+, qt5
+, stdenv
+, xlibsWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "mindmaster";
+  version = "7";
+
+  src = fetchurl {
+    url = "https://www.edrawsoft.com/archives/${pname}-${version}-amd64.deb";
+    sha256 = "1p0sjq6jmzp380jd9d8j2gy6lwqfyks2zkzhki1ynrjnky9fmaa7";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    alsaLib
+    cups.lib
+    dbus
+    freetype
+    fontconfig.lib
+    glib
+    libglvnd
+    libsForQt5.fcitx-qt5
+    libXcomposite
+    libXcursor
+    libXdamage
+    libXrandr
+    libXtst
+    libXi
+    nspr
+    nss
+    nssTools
+    qt5.qtsvg
+    stdenv.cc.cc.lib
+    xlibsWrapper
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -x $src .
+  '';
+
+  dontStrip = true;
+  
+  installPhase = ''
+    mkdir -p $out
+    mv opt/ $out
+    
+    #strip usr dir
+    mv usr/* $out
+
+    cd $out
+
+    # prepend $out to all references in desktop files
+    find -name "*.desktop" -exec sed -E -i "s:/usr/lib:$out/lib:g" {} \;
+  '';
+
+  meta = with lib; {
+    description = "Mind map visualiser";
+    homepage = "https://www.edrawsoft.com/mindmaster";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ skykanin ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e3a6fd640311..d6424c6892a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5193,6 +5193,8 @@ in
 
   mimetic = callPackage ../development/libraries/mimetic { };
 
+  mindmaster = callPackage ../applications/misc/mindmaster { };
+
   minetime = callPackage ../applications/office/minetime { };
 
   minio-client = callPackage ../tools/networking/minio-client { };
