From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] libmirisdr-4: init at 1.1.2
Date: Sun, 17 Apr 2022 16:52:10 +0000
Message-ID: <169078.patch.0e050b70208e@nixpkgs.nixlore.dev>
In-Reply-To: <169078@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078/commits/0e050b70208ed7cda67596a36096d8030b19632c
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added libmirisdr-4 depdendency to sdrangel
---
 pkgs/applications/radio/sdrangel/default.nix  |  2 ++
 .../libraries/libmirisdr-4/default.nix        | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/libmirisdr-4/default.nix

diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
index 1256bb8cb92d..11931b05c385 100644
--- a/pkgs/applications/radio/sdrangel/default.nix
+++ b/pkgs/applications/radio/sdrangel/default.nix
@@ -17,6 +17,7 @@
 , lib
 , ffmpeg
 , libiio
+, libmirisdr-4
 , libopus
 , libpulseaudio
 , libusb1
@@ -82,6 +83,7 @@ mkDerivation rec {
     hidapi
     libbladeRF
     libiio
+    libmirisdr-4
     libopus
     libpulseaudio
     libusb1
diff --git a/pkgs/development/libraries/libmirisdr-4/default.nix b/pkgs/development/libraries/libmirisdr-4/default.nix
new file mode 100644
index 000000000000..0d00545498f4
--- /dev/null
+++ b/pkgs/development/libraries/libmirisdr-4/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
+, libusb1
+} :
+
+stdenv.mkDerivation rec {
+  pname = "libmirisdr-4";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "f4exb";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "sha256-woqWZOlmPmye5fSANCns7KTLTnxNB3nH/v95sCXO1F4=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ libusb1 ];
+
+  cmakeFlags = [
+    "-DDETACH_KERNEL_DRIVER=ON"
+  ];
+
+  meta = with lib; {
+    description = "Mirics MSi001 + MSi2500 SDR device library";
+    homepage = "https://github.com/f4exb/libmirisdr-4";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ alexwinter ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c13a538ceeda..296656aa29de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7574,6 +7574,8 @@ with pkgs;
     gtk3 = if stdenv.isDarwin then gtk3-x11 else gtk3;
   };
 
+  libmirisdr-4 = callPackage ../development/libraries/libmirisdr-4 { };
+
   libshumate = callPackage ../development/libraries/libshumate { };
 
   libsmartcols = callPackage ../development/libraries/libsmartcols { };
