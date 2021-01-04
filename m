From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/34] lomiri.trust-store: init at unstable 2020-10-08
Date: Mon, 04 Jan 2021 02:49:33 +0000
Message-ID: <108366.patch.b2652a6f6413@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/b2652a6f6413b40b05625a05b4c2c1d19bce27a9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix             |  1 +
 pkgs/desktops/lomiri/trust-store/default.nix | 38 ++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/trust-store/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 08d1f9ca2eb1..8edc825a00e4 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -13,5 +13,6 @@ let
     ubuntu-ui-toolkit = callPackage ./ubuntu-ui-toolkit { };
     libqtdbusmock = callPackage ./libqtdbusmock { };
     dbus-cpp = callPackage ./dbus-cpp { };
+    trust-store = callPackage ./trust-store{ };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/trust-store/default.nix b/pkgs/desktops/lomiri/trust-store/default.nix
new file mode 100644
index 000000000000..5a6123d90087
--- /dev/null
+++ b/pkgs/desktops/lomiri/trust-store/default.nix
@@ -0,0 +1,38 @@
+{ mkDerivation, lib, fetchFromGitHub
+, cmake, cmake-extras, gtest, gmock, properties-cpp
+, qtbase, qtdeclarative, boost, mir_1, glog, process-cpp, dbus-cpp, libapparmor, dbus
+}:
+
+mkDerivation rec {
+  pname = "trust-store-unstable";
+  version = "2020-10-08";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "trust-store";
+    rev = "ad94b8bcdfeafc7ff7c80bc3693f8fecb4b9b70e";
+    sha256 = "1qfi1zmipx8rjb4hkibj6q9g9ps2rw8fqd7j3w739rqbikknp9z6";
+  };
+
+  # patches = [
+  #   ../patches/trust-store/0001-Remove-coverage-report.patch
+  #   ../patches/trust-store/0002-Use-pkg-config-for-GTest.patch
+  # ];
+
+  nativeBuildInputs = [ cmake cmake-extras gtest gmock properties-cpp ];
+
+  buildInputs = [ qtbase qtdeclarative boost mir_1 glog process-cpp dbus-cpp libapparmor dbus ];
+
+  meta = with lib; {
+    description = "C++11 library for persisting trust requests";
+    longDescription = ''
+      An API for creating, reading, updating and deleting trust requests answered by
+      users.
+      Provides a common implementation of a trust store to be used by trusted
+      helpers.
+    '';
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
