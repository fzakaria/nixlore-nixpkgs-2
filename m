From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] Netsurf libsvgtiny: 0.1.7 -> 0.1.7
Date: Mon, 28 Sep 2020 06:56:41 +0000
Message-ID: <98991.patch.a5c9ce767b1e@nixpkgs.nixlore.dev>
In-Reply-To: <98991@nixpkgs.nixlore.dev>
References: <98991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98991/commits/a5c9ce767b1eba17da40a7cf952831fd3448329b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/netsurf/libsvgtiny/default.nix       | 41 -------------------
 .../networking/browsers/netsurf/default.nix   |  1 +
 .../browsers/netsurf/libsvgtiny.nix           | 39 ++++++++++++++++++
 3 files changed, 40 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/applications/misc/netsurf/libsvgtiny/default.nix
 create mode 100644 pkgs/applications/networking/browsers/netsurf/libsvgtiny.nix

diff --git a/pkgs/applications/misc/netsurf/libsvgtiny/default.nix b/pkgs/applications/misc/netsurf/libsvgtiny/default.nix
deleted file mode 100644
index b6e1b5a1667e..000000000000
--- a/pkgs/applications/misc/netsurf/libsvgtiny/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, gperf
-, buildsystem
-, libdom
-, libhubbub
-, libparserutils
-, libwapcaplet
-}:
-
-stdenv.mkDerivation rec {
-
-  name = "netsurf-${libname}-${version}";
-  libname = "libsvgtiny";
-  version = "0.1.7";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/${libname}-${version}-src.tar.gz";
-    sha256 = "10bpkmvfpydj74im3r6kqm9vnvgib6afy0alx71q5n0w5yawy39c";
-  };
-
-  nativeBuildInputs = [ pkgconfig gperf ];
-  buildInputs = [
-    buildsystem
-    libdom
-    libhubbub
-    libparserutils
-    libwapcaplet
-  ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "NSSHARED=${buildsystem}/share/netsurf-buildsystem"
-  ];
-
-  meta = with stdenv.lib; {
-    homepage = "http://www.netsurf-browser.org/";
-    description = "NetSurf SVG decoder";
-    license = licenses.mit;
-    maintainers = [ maintainers.samueldr ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index 0698642af00d..6f2569548ed5 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -11,6 +11,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   libnspsl       = callPackage ./libnspsl.nix { };
   libnsutils     = callPackage ./libnsutils.nix { };
   libparserutils = callPackage ./libparserutils.nix { };
+  libsvgtiny     = callPackage ./libsvgtiny.nix { };
   libutf8proc    = callPackage ./libutf8proc.nix { };
   libwapcaplet   = callPackage ./libwapcaplet.nix { };
   nsgenbind      = callPackage ./nsgenbind.nix { };
diff --git a/pkgs/applications/networking/browsers/netsurf/libsvgtiny.nix b/pkgs/applications/networking/browsers/netsurf/libsvgtiny.nix
new file mode 100644
index 000000000000..aef154bbc17c
--- /dev/null
+++ b/pkgs/applications/networking/browsers/netsurf/libsvgtiny.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, pkgconfig, gperf
+, buildsystem
+, libdom
+, libhubbub
+, libparserutils
+, libwapcaplet
+}:
+
+stdenv.mkDerivation rec {
+  pname = "netsurf-${libname}";
+  libname = "libsvgtiny";
+  version = "0.1.7";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/${libname}-${version}-src.tar.gz";
+    sha256 = "sha256-LA3PlS8c2ILD6VQB75RZ8W27U8XT5FEjObL563add4E=";
+  };
+
+  nativeBuildInputs = [ pkgconfig gperf ];
+  buildInputs = [
+    libdom
+    libhubbub
+    libparserutils
+    libwapcaplet
+    buildsystem ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "NSSHARED=${buildsystem}/share/netsurf-buildsystem"
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://www.netsurf-browser.org/projects/${libname}/";
+    description = "NetSurf SVG decoder";
+    license = licenses.mit;
+    maintainers = [ maintainers.samueldr maintainers.AndersonTorres ];
+    platforms = platforms.linux;
+  };
+}
