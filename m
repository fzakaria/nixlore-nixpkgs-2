From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] lomiri.deviceinfo: init at unstable 2020-09-04
Date: Mon, 04 Jan 2021 02:49:40 +0000
Message-ID: <108366.patch.f62b960e0d4b@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/f62b960e0d4be5046c268e017dcfe0f2b4a87f71
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix            |  1 +
 pkgs/desktops/lomiri/deviceinfo/default.nix | 25 +++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/deviceinfo/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index ccd11ee4625d..62e656e695c4 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -20,5 +20,6 @@ let
     libqofono = callPackage ./libqofono { };
     gmenuharness = callPackage ./gmenuharness { };
     indicator-network = callPackage ./indicator-network { };
+    deviceinfo = callPackage ./deviceinfo { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/deviceinfo/default.nix b/pkgs/desktops/lomiri/deviceinfo/default.nix
new file mode 100644
index 000000000000..9ea391d4d7ee
--- /dev/null
+++ b/pkgs/desktops/lomiri/deviceinfo/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub
+, cmake, cmake-extras
+}:
+
+stdenv.mkDerivation rec {
+  pname = "deviceinfo-unstable";
+  version = "2020-09-04";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "deviceinfo";
+    rev = "a830f334a7cfe97723a2ba2811771ce39d381398";
+    sha256 = "19s9k7lwnhzbq24sm9nklxfpr4js2sh6rz1sjk57iqz7r1d1j1vq";
+  };
+
+  nativeBuildInputs = [ cmake cmake-extras ];
+
+  meta = with stdenv.lib; {
+    description = "Library to detect and configure devices";
+    homepage = "https://github.com/ubports/deviceinfo";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
