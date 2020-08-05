From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nspr_latest: init at 4.26
Date: Wed, 05 Aug 2020 17:35:40 +0000
Message-ID: <94746.patch.de38facb6675@nixpkgs.nixlore.dev>
In-Reply-To: <94746@nixpkgs.nixlore.dev>
References: <94746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94746/commits/de38facb667502825b3d4dcdfc406c45ff57db22
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firefox 79 needs this

based on cebca41b3c942568d1fc37ad963d428273e4a846
---
 .../networking/browsers/firefox/common.nix    |  6 ++-
 pkgs/development/libraries/nspr/latest.nix    | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 +-
 3 files changed, 60 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/nspr/latest.nix

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 506b5c70b921..bf57a36018d4 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -16,6 +16,7 @@
 
 ### backorted packages
 
+, nspr_latest
 , nss_latest
 , sqlite_3_31_1
 
@@ -99,6 +100,7 @@ let
 # Firefoxs requirements
 
 nss_pkg = if lib.versionAtLeast ffversion "74" then nss_latest else nss;
+nspr_pkg = if lib.versionAtLeast ffversion "79" then nspr_latest else nspr;
 sqlite_pkg = if lib.versionAtLeast ffversion "74" then sqlite_3_31_1 else sqlite;
 rust-cbindgen_pkg = if lib.versionAtLeast ffversion "77" then rust-cbindgen_latest else rust-cbindgen;
 
@@ -135,7 +137,7 @@ stdenv.mkDerivation ({
     # yasm can potentially be removed in future versions
     # https://bugzilla.mozilla.org/show_bug.cgi?id=1501796
     # https://groups.google.com/forum/#!msg/mozilla.dev.platform/o-8levmLU80/SM_zQvfzCQAJ
-    nspr nss_pkg
+    nspr_pkg nss_pkg
   ]
   ++ lib.optionals (lib.versionOlder ffversion "75") [ libvpx sqlite ]
   ++ lib.optional  (lib.versionAtLeast ffversion "75.0") libvpx_1_8
@@ -307,7 +309,7 @@ stdenv.mkDerivation ({
     version = ffversion;
     isFirefox3Like = true;
     gtk = gtk2;
-    inherit nspr;
+    nspr = nspr_pkg;
     inherit ffmpegSupport;
     inherit gssSupport;
     inherit execdir;
diff --git a/pkgs/development/libraries/nspr/latest.nix b/pkgs/development/libraries/nspr/latest.nix
new file mode 100644
index 000000000000..9ab89aaefbfe
--- /dev/null
+++ b/pkgs/development/libraries/nspr/latest.nix
@@ -0,0 +1,52 @@
+{ stdenv, fetchurl
+, CoreServices ? null
+, buildPackages }:
+
+let version = "4.26"; in
+
+stdenv.mkDerivation {
+  pname = "nspr";
+  inherit version;
+
+  src = fetchurl {
+    url = "mirror://mozilla/nspr/releases/v${version}/src/nspr-${version}.tar.gz";
+    sha256 = "0gbp3g9p4nhf0zrlvqi5883sqb9zdw0wk83lccpgskxphlni97gw";
+  };
+
+  patches = [
+    ./0001-Makefile-use-SOURCE_DATE_EPOCH-for-reproducibility.patch
+  ];
+
+  outputs = [ "out" "dev" ];
+  outputBin = "dev";
+
+  preConfigure = ''
+    cd nspr
+  '' + stdenv.lib.optionalString stdenv.isDarwin ''
+    substituteInPlace configure --replace '@executable_path/' "$out/lib/"
+    substituteInPlace configure.in --replace '@executable_path/' "$out/lib/"
+  '';
+
+  HOST_CC = "cc";
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  configureFlags = [
+    "--enable-optimize"
+    "--disable-debug"
+  ] ++ stdenv.lib.optional stdenv.is64bit "--enable-64bit";
+
+  postInstall = ''
+    find $out -name "*.a" -delete
+    moveToOutput share "$dev" # just aclocal
+  '';
+
+  buildInputs = [] ++ stdenv.lib.optionals stdenv.isDarwin [ CoreServices ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = "http://www.mozilla.org/projects/nspr/";
+    description = "Netscape Portable Runtime, a platform-neutral API for system-level and libc-like functions";
+    platforms = platforms.all;
+    license = licenses.mpl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7de1cc206d7b..d7558618af9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13543,8 +13543,11 @@ in
   nspr = callPackage ../development/libraries/nspr {
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
+  nspr_latest = lowPrio (callPackage ../development/libraries/nspr/latest.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  });
 
-  nss_latest = lowPrio (callPackage ../development/libraries/nss/latest.nix { });
+  nss_latest = lowPrio (callPackage ../development/libraries/nss/latest.nix { nspr = nspr_latest;});
   nss = lowPrio (callPackage ../development/libraries/nss { });
   nssTools = nss.tools;
 
