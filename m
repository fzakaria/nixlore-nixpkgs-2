From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/34] lomiri.ubuntu-app-launch: init at unstable 2018-11-03
Date: Mon, 04 Jan 2021 02:49:29 +0000
Message-ID: <108366.patch.8e82c8726ba2@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/8e82c8726ba2645597bb4320d973a83855f0f189
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  1 +
 .../lomiri/ubuntu-app-launch/default.nix      | 42 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/ubuntu-app-launch/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 3f61ce3b1133..8dad31ca6cd8 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -9,5 +9,6 @@ let
     geonames = callPackage ./geonames { };
     dbus-test-runner = callPackage ./dbus-test-runner{ };
     qmenumodel = callPackage ./qmenumodel { };
+    ubuntu-app-launch = callPackage ./ubuntu-app-launch { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/ubuntu-app-launch/default.nix b/pkgs/desktops/lomiri/ubuntu-app-launch/default.nix
new file mode 100644
index 000000000000..7956d48ec3e7
--- /dev/null
+++ b/pkgs/desktops/lomiri/ubuntu-app-launch/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchFromGitHub
+, cmake, cmake-extras
+, gobject-introspection, lttng-ust, json-glib, zeitgeist, dbus, dbus-test-runner, mir_1, curl, unity-api, gtest, gmock, properties-cpp
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ubuntu-app-launch-unstable";
+  version = "2018-11-03";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "ubuntu-app-launch";
+    # current branch to follow is "bionic_-_libertine-optional"
+    rev = "456c701bb221fd01fce95ece7f653076bda3ade7";
+    sha256 = "1cvy4q4r7p94615l8kbdsbhcjwisxd3aq767iydqa867cf1blrgx";
+  };
+
+  postPatch = ''
+    substituteInPlace tests/CMakeLists.txt \
+      --replace '$''\{GMOCK_LIBRARIES}' '$''\{GTEST_BOTH_LIBRARIES} $''\{GMOCK_LIBRARIES}'
+  '';
+
+  nativeBuildInputs = [ cmake cmake-extras ];
+
+  buildInputs = [ gobject-introspection lttng-ust json-glib zeitgeist dbus dbus-test-runner mir_1 curl unity-api gtest gmock properties-cpp ];
+
+  cmakeFlags = [
+    "-DCMAKE_C_FLAGS=-Wno-error=deprecated-declarations"
+    "-DCMAKE_CXX_FLAGS=-Wno-error=deprecated-declarations"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Session init system job for Launching Applications";
+    longDescription = ''
+      Upstart Job file and associated utilities that is used to launch
+      applications in a standard and confined way.
+    '';
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
