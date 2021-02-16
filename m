From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] wl-clipboard: rename from tools/misc to tools/wayland
Date: Tue, 16 Feb 2021 15:38:52 +0000
Message-ID: <113319.patch.e6070d1e084d@nixpkgs.nixlore.dev>
In-Reply-To: <113319@nixpkgs.nixlore.dev>
References: <113319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113319/commits/e6070d1e084df2baeb2e2d028b71f86888d57a26
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wl-clipboard/default.nix    | 25 ----------------
 pkgs/tools/wayland/wl-clipboard/default.nix | 32 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  4 +--
 3 files changed, 34 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/tools/misc/wl-clipboard/default.nix
 create mode 100644 pkgs/tools/wayland/wl-clipboard/default.nix

diff --git a/pkgs/tools/misc/wl-clipboard/default.nix b/pkgs/tools/misc/wl-clipboard/default.nix
deleted file mode 100644
index 676ff03ad9b4..000000000000
--- a/pkgs/tools/misc/wl-clipboard/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config
-, wayland, wayland-protocols }:
-
-stdenv.mkDerivation rec {
-  pname = "wl-clipboard";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "bugaevc";
-    repo = "wl-clipboard";
-    rev = "v${version}";
-    sha256 = "0c4w87ipsw09aii34szj9p0xfy0m00wyjpll0gb0aqmwa60p0c5d";
-  };
-
-  nativeBuildInputs = [ meson ninja pkg-config wayland-protocols ];
-  buildInputs = [ wayland ];
-
-  meta = with lib; {
-    description = "Command-line copy/paste utilities for Wayland";
-    homepage = "https://github.com/bugaevc/wl-clipboard";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ dywedir ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/tools/wayland/wl-clipboard/default.nix b/pkgs/tools/wayland/wl-clipboard/default.nix
new file mode 100644
index 000000000000..0c94e98335f8
--- /dev/null
+++ b/pkgs/tools/wayland/wl-clipboard/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, wayland
+, wayland-protocols
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wl-clipboard";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "bugaevc";
+    repo = "wl-clipboard";
+    rev = "v${version}";
+    sha256 = "0c4w87ipsw09aii34szj9p0xfy0m00wyjpll0gb0aqmwa60p0c5d";
+  };
+
+  nativeBuildInputs = [ meson ninja pkg-config wayland-protocols ];
+  buildInputs = [ wayland ];
+
+  meta = with lib; {
+    homepage = "https://github.com/bugaevc/wl-clipboard";
+    description = "Command-line copy/paste utilities for Wayland";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ dywedir ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a07b8155a4a..b30769eb21b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1972,6 +1972,8 @@ in
 
   wev = callPackage ../tools/wayland/wev { };
 
+  wl-clipboard = callPackage ../tools/wayland/wl-clipboard { };
+
   clipster = callPackage ../tools/misc/clipster { };
 
   contrast = callPackage ../applications/accessibility/contrast { };
@@ -3858,8 +3860,6 @@ in
 
   wayland-utils = callPackage ../tools/wayland/wayland-utils { };
 
-  wl-clipboard = callPackage ../tools/misc/wl-clipboard { };
-
   wlsunset = callPackage ../tools/wayland/wlsunset { };
 
   wob = callPackage ../tools/misc/wob { };
