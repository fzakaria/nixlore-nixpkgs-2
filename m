From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/34] lomiri.libqtdbusmock: init at unstable 2019-09-09
Date: Mon, 04 Jan 2021 02:49:31 +0000
Message-ID: <108366.patch.44249af41aa6@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/44249af41aa62b3765a1aaf90859f58c9e42b482
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  1 +
 .../desktops/lomiri/libqtdbusmock/default.nix | 30 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/libqtdbusmock/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index d28d6ee75c8b..a499c3828cca 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -11,5 +11,6 @@ let
     qmenumodel = callPackage ./qmenumodel { };
     ubuntu-app-launch = callPackage ./ubuntu-app-launch { };
     ubuntu-ui-toolkit = callPackage ./ubuntu-ui-toolkit { };
+    libqtdbusmock = callPackage ./libqtdbusmock { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/libqtdbusmock/default.nix b/pkgs/desktops/lomiri/libqtdbusmock/default.nix
new file mode 100644
index 000000000000..d6b933c9d0ab
--- /dev/null
+++ b/pkgs/desktops/lomiri/libqtdbusmock/default.nix
@@ -0,0 +1,30 @@
+{ mkDerivation, lib, fetchFromGitHub
+, cmake, cmake-extras
+, qtbase, libqtdbustest, networkmanager
+}:
+
+mkDerivation rec {
+  pname = "libqtdbusmock-unstable";
+  version = "2019-09-09";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "libqtdbusmock";
+    rev = "1e9fd84aa31c7b858b90e2bbbdcadf081549fa65";
+    sha256 = "1i1lwapnn9jk7wa8v4x88lc175snqzljz2773rbqfwa0i1rccb7g";
+  };
+
+  nativeBuildInputs = [ cmake cmake-extras ];
+
+  buildInputs = [ qtbase libqtdbustest networkmanager ];
+
+  meta= with lib; {
+    description = "Library for mocking DBus interactions using Qt";
+    longDescription = ''
+      A simple library for mocking DBus services with a Qt API.
+    '';
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
