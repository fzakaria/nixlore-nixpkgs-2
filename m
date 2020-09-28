From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] Netsurf libnspsl: 0.1.5 -> 0.1.6
Date: Mon, 28 Sep 2020 06:56:33 +0000
Message-ID: <98991.patch.88ef1ffe4612@nixpkgs.nixlore.dev>
In-Reply-To: <98991@nixpkgs.nixlore.dev>
References: <98991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98991/commits/88ef1ffe46125b01eefcf7f0f9b8a42f90907354
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/netsurf/libnspsl/default.nix         | 33 -------------------
 .../networking/browsers/netsurf/default.nix   |  1 +
 .../networking/browsers/netsurf/libnspsl.nix  | 30 +++++++++++++++++
 3 files changed, 31 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/applications/misc/netsurf/libnspsl/default.nix
 create mode 100644 pkgs/applications/networking/browsers/netsurf/libnspsl.nix

diff --git a/pkgs/applications/misc/netsurf/libnspsl/default.nix b/pkgs/applications/misc/netsurf/libnspsl/default.nix
deleted file mode 100644
index 5ded38d974e0..000000000000
--- a/pkgs/applications/misc/netsurf/libnspsl/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ stdenv, fetchurl, pkgconfig
-, buildsystem
-}:
-
-stdenv.mkDerivation rec {
-
-  name = "netsurf-${libname}-${version}";
-  libname = "libnspsl";
-  version = "0.1.5";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/${libname}-${version}-src.tar.gz";
-    sha256 = "0siq8zjfxv75i9fw6q5hkaijpdm1w3zskd5qk6vsvz8cqan4vifd";
-  };
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [
-    buildsystem
-  ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "NSSHARED=${buildsystem}/share/netsurf-buildsystem"
-  ];
-
-  meta = with stdenv.lib; {
-    homepage = "http://www.netsurf-browser.org/";
-    description = "NetSurf Public Suffix List - Handling library";
-    license = licenses.mit;
-    maintainers = [ maintainers.samueldr ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index db55e4026575..6c35be4c8da9 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -5,5 +5,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   libnsbmp       = callPackage ./libnsbmp.nix { };
   libnsgif       = callPackage ./libnsgif.nix { };
   libnslog       = callPackage ./libnslog.nix { };
+  libnspsl       = callPackage ./libnspsl.nix { };
   libparserutils = callPackage ./libparserutils.nix { };
 })
diff --git a/pkgs/applications/networking/browsers/netsurf/libnspsl.nix b/pkgs/applications/networking/browsers/netsurf/libnspsl.nix
new file mode 100644
index 000000000000..4338f78247c7
--- /dev/null
+++ b/pkgs/applications/networking/browsers/netsurf/libnspsl.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, pkgconfig
+, buildsystem
+}:
+
+stdenv.mkDerivation rec {
+  pname = "netsurf-${libname}";
+  libname = "libnspsl";
+  version = "0.1.6";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/${libname}-${version}-src.tar.gz";
+    sha256 = "sha256-08WCBct40xC/gcpVNHotCYcZzsrHBGvDZ5g7E4tFAgs=";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ buildsystem ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "NSSHARED=${buildsystem}/share/netsurf-buildsystem"
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://www.netsurf-browser.org/";
+    description = "NetSurf Public Suffix List - Handling library";
+    license = licenses.mit;
+    maintainers =  [ maintainers.samueldr maintainers.AndersonTorres ];
+    platforms = platforms.linux;
+  };
+}
