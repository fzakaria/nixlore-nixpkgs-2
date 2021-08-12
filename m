From: "Pooya Moradi" <pvonmoradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] avrdude: move the directory to pkgs/development/embedded/
Date: Thu, 12 Aug 2021 19:02:31 +0000
Message-ID: <133653.patch.5a87ddfe6401@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653/commits/5a87ddfe6401560d8a788eaf2e913341560cf8b7
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/avrdude/default.nix | 34 +++++++++++++++++++
 .../tools/misc/avrdude/default.nix            | 34 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 35 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/development/embedded/avrdude/default.nix
 delete mode 100644 pkgs/development/tools/misc/avrdude/default.nix

diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
new file mode 100644
index 000000000000..db2ffce50cec
--- /dev/null
+++ b/pkgs/development/embedded/avrdude/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchurl, bison, flex, libusb-compat-0_1, libelf, libftdi1, readline
+# docSupport is a big dependency, disabled by default
+, docSupport ? false, texLive ? null, texinfo ? null, texi2html ? null
+}:
+
+assert docSupport -> texLive != null && texinfo != null && texi2html != null;
+
+stdenv.mkDerivation rec {
+  pname = "avrdude";
+  version = "6.3";
+
+  src = fetchurl {
+    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "15m1w1qad3dj7r8n5ng1qqcaiyx1gyd6hnc3p2apgjllccdp77qg";
+  };
+
+  configureFlags = lib.optionals docSupport "--enable-doc";
+
+  buildInputs = [ bison flex libusb-compat-0_1 libelf libftdi1 readline ]
+    ++ lib.optionals docSupport [ texLive texinfo texi2html ];
+
+  meta = with lib; {
+    description = "Command-line tool for programming Atmel AVR microcontrollers";
+    longDescription = ''
+      AVRDUDE (AVR Downloader/UploaDEr) is an utility to
+      download/upload/manipulate the ROM and EEPROM contents of AVR
+      microcontrollers using the in-system programming technique (ISP).
+    '';
+    homepage = "https://www.nongnu.org/avrdude/";
+    license = licenses.gpl2Plus;
+    platforms = with platforms; linux ++ darwin;
+    maintainers = [ maintainers.bjornfor ];
+  };
+}
diff --git a/pkgs/development/tools/misc/avrdude/default.nix b/pkgs/development/tools/misc/avrdude/default.nix
deleted file mode 100644
index db2ffce50cec..000000000000
--- a/pkgs/development/tools/misc/avrdude/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchurl, bison, flex, libusb-compat-0_1, libelf, libftdi1, readline
-# docSupport is a big dependency, disabled by default
-, docSupport ? false, texLive ? null, texinfo ? null, texi2html ? null
-}:
-
-assert docSupport -> texLive != null && texinfo != null && texi2html != null;
-
-stdenv.mkDerivation rec {
-  pname = "avrdude";
-  version = "6.3";
-
-  src = fetchurl {
-    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "15m1w1qad3dj7r8n5ng1qqcaiyx1gyd6hnc3p2apgjllccdp77qg";
-  };
-
-  configureFlags = lib.optionals docSupport "--enable-doc";
-
-  buildInputs = [ bison flex libusb-compat-0_1 libelf libftdi1 readline ]
-    ++ lib.optionals docSupport [ texLive texinfo texi2html ];
-
-  meta = with lib; {
-    description = "Command-line tool for programming Atmel AVR microcontrollers";
-    longDescription = ''
-      AVRDUDE (AVR Downloader/UploaDEr) is an utility to
-      download/upload/manipulate the ROM and EEPROM contents of AVR
-      microcontrollers using the in-system programming technique (ISP).
-    '';
-    homepage = "https://www.nongnu.org/avrdude/";
-    license = licenses.gpl2Plus;
-    platforms = with platforms; linux ++ darwin;
-    maintainers = [ maintainers.bjornfor ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d74b6510f4d3..b5b0eed416e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13215,7 +13215,7 @@ with pkgs;
 
   automoc4 = callPackage ../development/tools/misc/automoc4 { };
 
-  avrdude = callPackage ../development/tools/misc/avrdude { };
+  avrdude = callPackage ../development/embedded/avrdude { };
 
   b4 = callPackage ../development/tools/b4 { };
 
