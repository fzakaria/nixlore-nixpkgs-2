From: "Luke Gorrie" <luke@snabb.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] spacenav: Added spacenavd, libspnav, spnavcfg packages
Date: Thu, 30 Jul 2020 13:27:17 +0000
Message-ID: <94234.patch.655cbf00f7ce@nixpkgs.nixlore.dev>
In-Reply-To: <94234@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234/commits/655cbf00f7ce878aa9cfe168851f5ff90e567168
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supports 3D input devices such as 3Dconnexion Spacemouse.
---
 pkgs/misc/spacenav/libspnav.nix  | 13 +++++++++++++
 pkgs/misc/spacenav/spacenavd.nix | 13 +++++++++++++
 pkgs/misc/spacenav/spnavcfg.nix  | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix  |  4 ++++
 4 files changed, 46 insertions(+)
 create mode 100644 pkgs/misc/spacenav/libspnav.nix
 create mode 100644 pkgs/misc/spacenav/spacenavd.nix
 create mode 100644 pkgs/misc/spacenav/spnavcfg.nix

diff --git a/pkgs/misc/spacenav/libspnav.nix b/pkgs/misc/spacenav/libspnav.nix
new file mode 100644
index 000000000000..d012f8bd0ec7
--- /dev/null
+++ b/pkgs/misc/spacenav/libspnav.nix
@@ -0,0 +1,13 @@
+{ stdenv, fetchurl, xorg }:
+
+stdenv.mkDerivation {
+  pname = "libspnav";
+  version = "0.2.3";
+  src = fetchurl {
+    url = "https://github.com/FreeSpacenav/libspnav/releases/download/libspnav-0.2.3/libspnav-0.2.3.tar.gz";
+    sha256 = "14qzbzpfdb0dfscj4n0g8h8n71fcmh0ix2c7nhldlpbagyxxgr3s";
+  };
+  buildInputs = [ xorg.libX11 ];
+}
+
+
diff --git a/pkgs/misc/spacenav/spacenavd.nix b/pkgs/misc/spacenav/spacenavd.nix
new file mode 100644
index 000000000000..26f4d3e064aa
--- /dev/null
+++ b/pkgs/misc/spacenav/spacenavd.nix
@@ -0,0 +1,13 @@
+{ stdenv, fetchurl, xorg }:
+
+stdenv.mkDerivation {
+  pname = "spacenavd";
+  version = "0.7.1";
+  src = fetchurl {
+    url = "https://github.com/FreeSpacenav/spacenavd/releases/download/v0.7.1/spacenavd-0.7.1.tar.gz";
+    sha256 = "0awxa90rqmpvwa04fy1wz0hq0cq4c579h5hgmjdwgavxhjdy2rlj";
+  };
+  buildInputs = [ xorg.libX11 ];
+}
+
+
diff --git a/pkgs/misc/spacenav/spnavcfg.nix b/pkgs/misc/spacenav/spnavcfg.nix
new file mode 100644
index 000000000000..5221a9741d02
--- /dev/null
+++ b/pkgs/misc/spacenav/spnavcfg.nix
@@ -0,0 +1,16 @@
+{ stdenv, fetchurl, xorg, pkg-config, gtk2 }:
+
+stdenv.mkDerivation {
+  pname = "spnavcfg";
+  version = "0.3";
+  src = fetchurl {
+    url = "https://github.com/FreeSpacenav/spnavcfg/releases/download/spnavcfg-0.3/spnavcfg-0.3.tar.gz";
+    sha256 = "1msbxb6i01irrc5b5dvbxirwzf415y9cbdh8pz046hmx9s6hp5ac";
+  };
+  buildInputs = [ xorg.libX11 pkg-config gtk2 ];
+  preConfigure = ''
+    substituteInPlace Makefile.in --replace 4775 0775
+  '';
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e61e8e51b79..359c3556263b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27246,4 +27246,8 @@ in
   gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };
 
   navidrome = callPackage ../servers/misc/navidrome {};
+
+  spacenavd = callPackage ../misc/spacenav/spacenavd.nix {};
+  libspnav = callPackage ../misc/spacenav/libspnav.nix {};
+  spnavcfg = callPackage ../misc/spacenav/spnavcfg.nix {};
 }
