From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/34] lomiri.libqofono: init at 0.103
Date: Mon, 04 Jan 2021 02:49:37 +0000
Message-ID: <108366.patch.1102d9a1d11d@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/1102d9a1d11d9ddc5cc619623f67c843a8e913e0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix           |  3 +-
 pkgs/desktops/lomiri/libqofono/default.nix | 37 ++++++++++++++++++++++
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/desktops/lomiri/libqofono/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 353d0c6c9a8b..89939eb9c1f1 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -16,6 +16,7 @@ let
     dbus-cpp = callPackage ./dbus-cpp { };
     trust-store = callPackage ./trust-store { };
     system-settings = callPackage ./system-settings { };
-    url-dispatcher = callPackage ./url-dispatcher{ };
+    url-dispatcher = callPackage ./url-dispatcher { };
+    libqofono = callPackage ./libqofono { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/libqofono/default.nix b/pkgs/desktops/lomiri/libqofono/default.nix
new file mode 100644
index 000000000000..d6d305d93158
--- /dev/null
+++ b/pkgs/desktops/lomiri/libqofono/default.nix
@@ -0,0 +1,37 @@
+{ mkDerivation, lib, fetchFromGitLab
+, qmake, qtbase
+}:
+
+mkDerivation rec {
+  pname = "libqofono";
+  version = "0.103";
+
+  src = fetchFromGitLab {
+    domain = "git.sailfishos.org";
+    owner = "mer-core";
+    repo = "libqofono";
+    rev = version;
+    sha256 = "1ly5aj412ljcjvhqyry6nhiglbzzhczsy1a6w4i4fja60b2m1z45";
+  };
+
+  postPatch = ''
+    for proFile in {src/src,test/auto/{tests/tests.xml,tst_qofono/tst_qofono},ofonotest/ofonotest}.pro test/auto/tests/testcase.pri; do
+      substituteInPlace $proFile \
+        --replace '$''\$[QT_INSTALL_LIBS]' "$out/lib" \
+        --replace '$''\$[QT_INSTALL_PREFIX]' "$out" \
+        --replace '/opt' "$out/opt"
+    done
+  '';
+
+  nativeBuildInputs = [ qmake ];
+
+  buildInputs = [ qtbase ];
+
+  meta = with lib; {
+    description = "A library for accessing the ofono daemon, and a declarative plugin for it";
+    homepage = "https://git.sailfishos.org/mer-core/libqofono";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
