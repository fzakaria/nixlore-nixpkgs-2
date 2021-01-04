From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/34] libqtdbustest: init at unstable 2018-06-11
Date: Mon, 04 Jan 2021 02:49:24 +0000
Message-ID: <108366.patch.e6584ad7b153@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/e6584ad7b1530dd3e12094b095603a78744ff666
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  1 +
 .../desktops/lomiri/libqtdbustest/default.nix | 28 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/libqtdbustest/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index addf800e2a48..807ffcf2c7c5 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -4,5 +4,6 @@
 let
   packages = self: with self; {
     cmake-extras = callPackage ./cmake-extras { };
+    libqtdbustest = callPackage ./libqtdbustest { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/libqtdbustest/default.nix b/pkgs/desktops/lomiri/libqtdbustest/default.nix
new file mode 100644
index 000000000000..679480e96185
--- /dev/null
+++ b/pkgs/desktops/lomiri/libqtdbustest/default.nix
@@ -0,0 +1,28 @@
+{ mkDerivation, lib, fetchFromGitHub
+, cmake, cmake-extras
+, qtbase
+}:
+
+mkDerivation rec {
+  pname = "libqtdbustest-unstable";
+  version = "2018-06-11";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "libqtdbustest";
+    rev = "24e410ea77c9fa08894365c60bf08811a3b60bc0";
+    sha256 = "0py8x5qkqywfl6d14g60fn7x735qshlpc6lnk4676f8zllm8vy31";
+  };
+
+  nativeBuildInputs = [ cmake cmake-extras ];
+
+  buildInputs = [ qtbase ];
+
+  meta = with lib; {
+    description = "A simple library for testing Qt based DBus services and clients.";
+    homepage = "https://github.com/ubports/libqtdbustest";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
