From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbutil: init at 1.4.1
Date: Sun, 04 Oct 2020 12:44:03 +0000
Message-ID: <99547.patch.7997c5150c63@nixpkgs.nixlore.dev>
In-Reply-To: <99547@nixpkgs.nixlore.dev>
References: <99547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99547/commits/7997c5150c63f2b4621a984c471e3c882305a777
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rbutil/default.nix | 38 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/misc/rbutil/default.nix

diff --git a/pkgs/applications/misc/rbutil/default.nix b/pkgs/applications/misc/rbutil/default.nix
new file mode 100644
index 000000000000..ee3d0f736693
--- /dev/null
+++ b/pkgs/applications/misc/rbutil/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, lib, fetchurl, mkDerivation
+, cryptopp
+, qmake
+, libusb
+, qttools
+, pkg-config
+, wrapQtAppsHook }:
+
+mkDerivation rec {
+  pname = "RockboxUtility";
+  version = "1.4.1";
+
+  src = fetchurl {
+    url = "http://download.rockbox.org/rbutil/source/RockboxUtility-v${version}-src.tar.bz2";
+    sha256 = "0zm9f01a810y7aq0nravbsl0vs9vargwvxnfl4iz9qsqygwlj69y";
+  };
+
+  sourceRoot = "${pname}-v${version}/rbutil/rbutilqt";
+
+  buildInputs = [ wrapQtAppsHook qmake cryptopp libusb qttools pkg-config ];
+
+  preConfigure = ''
+    lrelease rbutilqt.pro
+  '';
+
+  installPhase = ''
+    install -dm 755 "$out"/{bin,share/{applications,pixmaps}}
+    install -m 755 {,"$out"/bin/}RockboxUtility
+    install -m 644 icons/rockbox-256.png "$out"/share/pixmaps/rbutil.png
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://www.rockbox.org/twiki/bin/view/Main/RockboxUtility;
+    description = "QT GUI for Rockbox Utility";
+    maintainers = with maintainers; [ makefu ];
+    license = licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 672c7e5a3da3..b129791a100d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2417,6 +2417,8 @@ in
 
   razergenie = libsForQt5.callPackage ../applications/misc/razergenie { };
 
+  rbutil = libsForQt5.callPackage ../applications/misc/rbutil { };
+
   ring-daemon = callPackage ../applications/networking/instant-messengers/ring-daemon { };
 
   ripasso-cursive = callPackage ../tools/security/ripasso/cursive.nix {
