From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] enlightenment.terminology: move to pkgs/desktops/enlightenment/terminology/
Date: Fri, 31 Jul 2020 13:09:19 +0000
Message-ID: <94336.patch.5eea1c16db7b@nixpkgs.nixlore.dev>
In-Reply-To: <94336@nixpkgs.nixlore.dev>
References: <94336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94336/commits/5eea1c16db7bd8aed35b596d75c7487ca0e69465
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/default.nix       |  2 +-
 pkgs/desktops/enlightenment/terminology.nix   | 32 -------------------
 .../enlightenment/terminology/default.nix     | 32 +++++++++++++++++++
 3 files changed, 33 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/desktops/enlightenment/terminology.nix
 create mode 100644 pkgs/desktops/enlightenment/terminology/default.nix

diff --git a/pkgs/desktops/enlightenment/default.nix b/pkgs/desktops/enlightenment/default.nix
index 36b53c3c9a09..f95d75a25e1b 100644
--- a/pkgs/desktops/enlightenment/default.nix
+++ b/pkgs/desktops/enlightenment/default.nix
@@ -8,7 +8,7 @@
 
   #### APPLICATIONS
   econnman = callPackage ./econnman { };
-  terminology = callPackage ./terminology.nix { };
+  terminology = callPackage ./terminology { };
   rage = callPackage ./rage.nix { };
   ephoto = callPackage ./ephoto.nix { };
 }
diff --git a/pkgs/desktops/enlightenment/terminology.nix b/pkgs/desktops/enlightenment/terminology.nix
deleted file mode 100644
index 72aab7617541..000000000000
--- a/pkgs/desktops/enlightenment/terminology.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, fetchurl, meson, ninja, pkgconfig, efl, pcre, mesa, makeWrapper }:
-
-stdenv.mkDerivation rec {
-  pname = "terminology";
-  version = "1.8.0";
-
-  src = fetchurl {
-    url = "http://download.enlightenment.org/rel/apps/${pname}/${pname}-${version}.tar.xz";
-    sha256 = "0pvn8mdzxlx7181xdha32fbr0w8xl7hsnb3hfxr5099g841v1xf6";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkgconfig
-    makeWrapper
-  ];
-
-  buildInputs = [
-    efl
-    pcre
-    mesa
-  ];
-
-  meta = {
-    description = "Powerful terminal emulator based on EFL";
-    homepage = "https://www.enlightenment.org/about-terminology";
-    license = stdenv.lib.licenses.bsd2;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = with stdenv.lib.maintainers; [ matejc tstrobel ftrvxmtrx romildo ];
-  };
-}
diff --git a/pkgs/desktops/enlightenment/terminology/default.nix b/pkgs/desktops/enlightenment/terminology/default.nix
new file mode 100644
index 000000000000..72aab7617541
--- /dev/null
+++ b/pkgs/desktops/enlightenment/terminology/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchurl, meson, ninja, pkgconfig, efl, pcre, mesa, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "terminology";
+  version = "1.8.0";
+
+  src = fetchurl {
+    url = "http://download.enlightenment.org/rel/apps/${pname}/${pname}-${version}.tar.xz";
+    sha256 = "0pvn8mdzxlx7181xdha32fbr0w8xl7hsnb3hfxr5099g841v1xf6";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+    makeWrapper
+  ];
+
+  buildInputs = [
+    efl
+    pcre
+    mesa
+  ];
+
+  meta = {
+    description = "Powerful terminal emulator based on EFL";
+    homepage = "https://www.enlightenment.org/about-terminology";
+    license = stdenv.lib.licenses.bsd2;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ matejc tstrobel ftrvxmtrx romildo ];
+  };
+}
