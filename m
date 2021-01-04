From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/34] lomiri.gmenuharness: init at unstable 2020-05-17
Date: Mon, 04 Jan 2021 02:49:38 +0000
Message-ID: <108366.patch.9979529d2c70@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/9979529d2c7021f8882929735fbc90e1675a26c4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  1 +
 pkgs/desktops/lomiri/gmenuharness/default.nix | 31 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/gmenuharness/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 89939eb9c1f1..15f43d8a49f7 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -18,5 +18,6 @@ let
     system-settings = callPackage ./system-settings { };
     url-dispatcher = callPackage ./url-dispatcher { };
     libqofono = callPackage ./libqofono { };
+    gmenuharness = callPackage ./gmenuharness { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/gmenuharness/default.nix b/pkgs/desktops/lomiri/gmenuharness/default.nix
new file mode 100644
index 000000000000..e0c8aa84edac
--- /dev/null
+++ b/pkgs/desktops/lomiri/gmenuharness/default.nix
@@ -0,0 +1,31 @@
+{ mkDerivation, lib, fetchFromGitHub
+, cmake, cmake-extras
+, glib, unity-api, qtbase, libqtdbustest
+}:
+
+mkDerivation rec {
+  pname = "gmenuharness-unstable";
+  version = "2020-05-17";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "gmenuharness";
+    rev = "c7242648fa0a85b6ff810db8676deb7e51974182";
+    sha256 = "1m7mf2rx7rsw0ipyjkq0m5cm5hzd2g7hkyhj7grn3cfymvg9avnl";
+  };
+
+  nativeBuildInputs = [ cmake cmake-extras ];
+
+  buildInputs = [ glib unity-api qtbase libqtdbustest ];
+
+  meta = with lib; {
+    description = "GMenu harness library";
+    longDescription = ''
+      This is a library to test GMenuModel structures.
+    '';
+    homepage = "https://launchpad.net/gmenuharness";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
