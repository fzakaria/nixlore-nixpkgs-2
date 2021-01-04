From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/34] lomiri.qdjango: init at unstable 2018-03-07
Date: Mon, 04 Jan 2021 02:49:41 +0000
Message-ID: <108366.patch.77f100e06dfa@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/77f100e06dfa3daa51aa8952cecedb7b2d19b821
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix         |  1 +
 pkgs/desktops/lomiri/qdjango/default.nix | 49 ++++++++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/qdjango/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 62e656e695c4..6ff975a65e44 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -21,5 +21,6 @@ let
     gmenuharness = callPackage ./gmenuharness { };
     indicator-network = callPackage ./indicator-network { };
     deviceinfo = callPackage ./deviceinfo { };
+    qdjango = callPackage ./qdjango { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/qdjango/default.nix b/pkgs/desktops/lomiri/qdjango/default.nix
new file mode 100644
index 000000000000..1173dfc4e299
--- /dev/null
+++ b/pkgs/desktops/lomiri/qdjango/default.nix
@@ -0,0 +1,49 @@
+{ mkDerivation, lib, fetchFromGitHub
+, qmake, doxygen
+, qtbase
+}:
+
+mkDerivation rec {
+  pname = "qdjango-unstable";
+  version = "2018-03-07";
+
+  src = fetchFromGitHub {
+    owner = "jlaine";
+    repo = "qdjango";
+    rev = "bda4755ece9d173a67b880e498027fcdc51598a8";
+    sha256 = "0jf2ycp17j22pbwykl4746znhwc9xwi0937j6bavvgr5q9zd3iz4";
+  };
+
+  postPatch = ''
+    substituteInPlace qdjango.pro \
+      --replace 'dist.depends = docs' 'htmldocs.depends = docs'
+  '';
+
+  nativeBuildInputs = [ qmake doxygen ];
+
+  buildInputs = [ qtbase ];
+
+  postConfigure = ''
+    # This project provides Qt Tests (testlib, testcase) and wants to install them to qtbase's directory
+    # Force recursive Makefile creation, manually patch qtbase paths
+    make qmake_all
+    for makeFile in $(find tests -name Makefile); do
+      echo $makeFile
+      substituteInPlace $makeFile \
+        --replace '$(INSTALL_ROOT)${qtbase.dev}/tests/' '$(INSTALL_ROOT)${placeholder "out"}/tests/'
+    done
+  '';
+
+  postInstall = ''
+    # These don't seem to be required to be installed in the first place, and they cause /build reference problems
+    rm -rf $out/tests
+  '';
+
+  meta = with lib; {
+    description = "A Qt-based C++ web framework";
+    homepage = "https://github.com/jlaine/qdjango/";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.all;
+  };
+}
