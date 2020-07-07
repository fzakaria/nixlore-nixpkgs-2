From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/47] deepin.gio-qt: init at 0.0.9
Date: Tue, 07 Jul 2020 19:35:58 +0000
Message-ID: <92625.patch.6f42fddce20d@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/6f42fddce20d44a183dd390240b67877f363337c
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/default.nix        |  1 +
 pkgs/desktops/deepin/gio-qt/default.nix | 50 +++++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/desktops/deepin/gio-qt/default.nix

diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index b177b2ccf356..db75e9d89ed7 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -47,6 +47,7 @@ let
     dtkcore = callPackage ./dtkcore { };
     dtkwidget = callPackage ./dtkwidget { };
     dtkwm = callPackage ./dtkwm { };
+    gio-qt = callPackage ./gio-qt { };
     go-dbus-factory = callPackage ./go-dbus-factory { };
     go-gir-generator = callPackage ./go-gir-generator { };
     go-lib = callPackage ./go-lib { };
diff --git a/pkgs/desktops/deepin/gio-qt/default.nix b/pkgs/desktops/deepin/gio-qt/default.nix
new file mode 100644
index 000000000000..035593dbe549
--- /dev/null
+++ b/pkgs/desktops/deepin/gio-qt/default.nix
@@ -0,0 +1,50 @@
+{ stdenv
+, mkDerivation
+, fetchFromGitHub
+, cmake
+, pkg-config
+, glibmm
+, qtbase
+, deepin
+}:
+
+mkDerivation rec {
+  pname = "gio-qt";
+  version = "0.0.9";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    sha256 = "1v0bg0r0clfdlp10n6hb4kh7wyszama6mb8q91qhqd741bv0r4m9";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    deepin.setupHook
+  ];
+
+  propagatedBuildInputs = [
+    glibmm
+    qtbase
+  ];
+
+  postPatch = ''
+    searchHardCodedPaths  # debugging
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_DOCS=OFF"
+  ];
+
+  passthru.updateScript = deepin.updateScript { inherit pname version src; };
+
+  meta = with stdenv.lib; {
+    description = "Qt wrapper library of Gio";
+    homepage = "https://github.com/linuxdeepin/gio-qt";
+    license = licenses.lgpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
