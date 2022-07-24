From: "Luiz Ribeiro" <luizribeiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapysdr: fix pkg-config paths
Date: Sun, 24 Jul 2022 18:58:40 +0000
Message-ID: <182731.patch.20fb8cb774f1@nixpkgs.nixlore.dev>
In-Reply-To: <182731@nixpkgs.nixlore.dev>
References: <182731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182731/commits/20fb8cb774f14c67998dc7957a8f473471fbd7a9
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/soapysdr/default.nix       |  5 +++++
 .../radio/soapysdr/fix-pkgconfig.patch             | 14 ++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/radio/soapysdr/fix-pkgconfig.patch

diff --git a/pkgs/applications/radio/soapysdr/default.nix b/pkgs/applications/radio/soapysdr/default.nix
index 1e5052d4f9be..422e665b9372 100644
--- a/pkgs/applications/radio/soapysdr/default.nix
+++ b/pkgs/applications/radio/soapysdr/default.nix
@@ -25,6 +25,11 @@ in stdenv.mkDerivation {
     sha256 = "19f2x0pkxvf9figa0pl6xqlcz8fblvqb19mcnj632p0l8vk6qdv2";
   };
 
+  patches = [
+    # see https://github.com/pothosware/SoapySDR/issues/352 for upstream issue
+    ./fix-pkgconfig.patch
+  ];
+
   nativeBuildInputs = [ cmake makeWrapper pkg-config ];
   buildInputs = [ libusb-compat-0_1 ncurses ]
     ++ lib.optionals usePython [ python swig2 ];
diff --git a/pkgs/applications/radio/soapysdr/fix-pkgconfig.patch b/pkgs/applications/radio/soapysdr/fix-pkgconfig.patch
new file mode 100644
index 000000000000..d4b15e3f99bc
--- /dev/null
+++ b/pkgs/applications/radio/soapysdr/fix-pkgconfig.patch
@@ -0,0 +1,14 @@
+diff --git a/lib/SoapySDR.in.pc b/lib/SoapySDR.in.pc
+index a1ca698..fd2f4c0 100644
+--- a/lib/SoapySDR.in.pc
++++ b/lib/SoapySDR.in.pc
+@@ -1,7 +1,5 @@
+-prefix=@CMAKE_INSTALL_PREFIX@
+-exec_prefix=${prefix}
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+ 
+ Name: Soapy SDR
+ Description: Vendor and platform neutral SDR interface library.
