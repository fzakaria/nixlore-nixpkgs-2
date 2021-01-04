From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/34] lomiri.unity8: init at unstable 2020-11-30
Date: Mon, 04 Jan 2021 02:49:44 +0000
Message-ID: <108366.patch.41ae3b2d940f@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/41ae3b2d940f42faa4695dd91e6e197f8d7d105a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix        |  1 +
 pkgs/desktops/lomiri/unity8/default.nix | 48 +++++++++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/unity8/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 8cb2df8d2b21..13fdd1ae7bfd 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -24,5 +24,6 @@ let
     qdjango = callPackage ./qdjango { };
     libusermetrics = callPackage ./libusermetrics { };
     ubuntu-download-manager = callPackage ./ubuntu-download-manager { };
+    unity8 = callPackage ./unity8 { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/unity8/default.nix b/pkgs/desktops/lomiri/unity8/default.nix
new file mode 100644
index 000000000000..fafa3c271564
--- /dev/null
+++ b/pkgs/desktops/lomiri/unity8/default.nix
@@ -0,0 +1,48 @@
+{ mkDerivation, lib, fetchFromGitHub, fetchpatch
+, cmake, cmake-extras
+, unity-api, geonames, qmenumodel, ubuntu-app-launch, gnome3, gtk3, mir_1, qtbase, ubuntu-ui-toolkit, libqtdbustest, libqtdbusmock, system-settings, indicator-network, gsettings-qt, deviceinfo, dbus-test-runner, libusermetrics, lightdm_qt, xvfb_run, ubuntu-download-manager, libevdev, qtquickcontrols2, pam, properties-cpp
+}:
+
+mkDerivation rec {
+  pname = "unity8-unstable";
+  version = "2020-11-30";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "unity8";
+    rev = "39876885449df890f936edcb5b7bc6a63e80f0a0";
+    sha256 = "1441bbyh5v38qkjm1f9dyhx7dbcrjn48b0wsggpnvfzkl5h9hdrf";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.manjaro.org/manjaro-arm/packages/community/lomiri-dev/unity8-git/-/raw/ce604e26acb1afc28fcea9748b107ebb2f568364/NoDpkgParse.patch";
+      sha256 = "15brdgj8cm70yhjby9p0c10flnvzhvwp5mvfdgmjdkv7zkvlg7b4";
+    })
+  ];
+
+  postPatch = ''
+    patchShebangs .
+    substituteInPlace CMakeLists.txt \
+      --replace 'ubuntu-app-launch-2' 'ubuntu-app-launch-3'
+    substituteInPlace tests/uqmlscene/CMakeLists.txt \
+      --replace 'set_target_properties(uqmlscene PROPERTIES INCLUDE_DIRECTORIES $''\{XCB_INCLUDE_DIRS})' \
+        'include_directories($''\{XCB_INCLUDE_DIRS})'
+  '';
+
+  nativeBuildInputs = [ cmake cmake-extras ];
+
+  buildInputs = [ unity-api geonames qmenumodel ubuntu-app-launch gnome3.gnome-desktop gtk3 mir_1 ubuntu-ui-toolkit libqtdbustest libqtdbusmock qtbase system-settings indicator-network gsettings-qt deviceinfo dbus-test-runner libusermetrics lightdm_qt xvfb_run ubuntu-download-manager libevdev qtquickcontrols2 pam properties-cpp ];
+
+  meta = with lib; {
+    description = "A convergent desktop environment.";
+    longDescription = ''
+      A convergent desktop environment. Now called Lomiri, but still developed in
+      this repository.
+    '';
+    homepage = "https://unity8.io/";
+    license = with licenses; [ gpl3Only lgpl21Only ];
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
