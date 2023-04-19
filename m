From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] libosmocore: add janik as maintainer, move to osmocom dir
Date: Wed, 19 Apr 2023 20:24:36 +0000
Message-ID: <227131.patch.4f01c5e97213@nixpkgs.nixlore.dev>
In-Reply-To: <227131@nixpkgs.nixlore.dev>
References: <227131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227131/commits/4f01c5e97213a6d844f8db4384b6b917cc402f5c
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/libosmocore/default.nix | 56 -----------------
 pkgs/servers/osmocom/libosmocore/default.nix  | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 61 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/misc/libosmocore/default.nix
 create mode 100644 pkgs/servers/osmocom/libosmocore/default.nix

diff --git a/pkgs/applications/misc/libosmocore/default.nix b/pkgs/applications/misc/libosmocore/default.nix
deleted file mode 100644
index 5f9ce0a9a647..000000000000
--- a/pkgs/applications/misc/libosmocore/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib, stdenv
-, autoreconfHook
-, fetchFromGitHub
-, gnutls
-, libmnl
-, libusb1
-, lksctp-tools
-, pcsclite
-, pkg-config
-, python3
-, talloc
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libosmocore";
-  version = "1.8.0";
-
-  src = fetchFromGitHub {
-    owner = "osmocom";
-    repo = "libosmocore";
-    rev = version;
-    hash = "sha256-xs8XI6xIUIZ7e0b+z4+FB6jNGY08t1wI4Ud8EHdi93I=";
-  };
-
-  postPatch = ''
-    echo "${version}" > .tarball-version
-  '';
-
-  propagatedBuildInputs = [
-    talloc
-    libmnl
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    gnutls
-    libusb1
-    lksctp-tools
-    pcsclite
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Set of Osmocom core libraries";
-    homepage = "https://github.com/osmocom/libosmocore";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ mog ];
-  };
-}
diff --git a/pkgs/servers/osmocom/libosmocore/default.nix b/pkgs/servers/osmocom/libosmocore/default.nix
new file mode 100644
index 000000000000..843f6786464c
--- /dev/null
+++ b/pkgs/servers/osmocom/libosmocore/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, autoreconfHook
+, fetchFromGitHub
+, gnutls
+, libmnl
+, libusb1
+, lksctp-tools
+, pcsclite
+, pkg-config
+, python3
+, talloc
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libosmocore";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "osmocom";
+    repo = "libosmocore";
+    rev = version;
+    hash = "sha256-xs8XI6xIUIZ7e0b+z4+FB6jNGY08t1wI4Ud8EHdi93I=";
+  };
+
+  postPatch = ''
+    echo "${version}" > .tarball-version
+  '';
+
+  propagatedBuildInputs = [
+    talloc
+    libmnl
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    gnutls
+    libusb1
+    lksctp-tools
+    pcsclite
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Set of Osmocom core libraries";
+    homepage = "https://github.com/osmocom/libosmocore";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      mog
+      janik
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89d0a2fae172..a4e580f0dbb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22000,7 +22000,7 @@ with pkgs;
 
   libosmium = callPackage ../development/libraries/libosmium { };
 
-  libosmocore = callPackage ../applications/misc/libosmocore { };
+  libosmocore = callPackage ../servers/osmocom/libosmocore { };
 
   libosmscout = libsForQt5.callPackage ../development/libraries/libosmscout { };
 
