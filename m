From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: format, cleanup
Date: Fri, 06 Aug 2021 07:19:59 +0000
Message-ID: <132861.patch.a08e1ea7f9c1@nixpkgs.nixlore.dev>
In-Reply-To: <132861@nixpkgs.nixlore.dev>
References: <132861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132861/commits/a08e1ea7f9c1d8fcdca96cb316b91af56dd84cb0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/unbound/python.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/networking/unbound/python.nix b/pkgs/tools/networking/unbound/python.nix
index a141d85b7fce..311a7812b902 100644
--- a/pkgs/tools/networking/unbound/python.nix
+++ b/pkgs/tools/networking/unbound/python.nix
@@ -2,12 +2,13 @@
 
 let
   inherit (pythonPackages) python;
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "pyunbound";
   version = "1.13.1";
 
   src = fetchurl {
-    url = "http://unbound.net/downloads/unbound-${version}.tar.gz";
+    url = "https://nlnetlabs.nl/downloads/unbound/unbound-${version}.tar.gz";
     sha256 = "sha256-hQTZe4/FvYlzRcldEW4O4N34yP+ZWQqytL0TJ4yfULg=";
   };
 
@@ -15,9 +16,10 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [ openssl expat libevent python ];
 
-  postPatch = ''substituteInPlace Makefile.in \
-    --replace "\$(DESTDIR)\$(PYTHON_SITE_PKG)" "$out/${python.sitePackages}" \
-    --replace "\$(LIBTOOL) --mode=install cp _unbound.la" "cp _unbound.la"
+  postPatch = ''
+    substituteInPlace Makefile.in \
+      --replace "\$(DESTDIR)\$(PYTHON_SITE_PKG)" "$out/${python.sitePackages}" \
+      --replace "\$(LIBTOOL) --mode=install cp _unbound.la" "cp _unbound.la"
   '';
 
   preConfigure = "export PYTHON_VERSION=${python.pythonVersion}";
@@ -41,7 +43,7 @@ in stdenv.mkDerivation rec {
     cp .libs/_unbound.so .libs/libunbound.so* $out/${python.sitePackages}
     substituteInPlace _unbound.la \
       --replace "-L.libs $PWD/libunbound.la" "-L$out/${python.sitePackages}"
-    '';
+  '';
 
   installFlags = [
     "configfile=\${out}/etc/unbound/unbound.conf"
@@ -56,7 +58,7 @@ in stdenv.mkDerivation rec {
     $out/bin/unbound-anchor -l | head -1 > $out/etc/${pname}/root.anchor
     $out/bin/unbound-anchor -l | tail --lines=+2 - > $out/etc/${pname}/root.key
     # We don't need anything else
-    rm -fR $out/bin $out/share $out/include $out/etc/unbound
+    rm -r $out/bin $out/share $out/include $out/etc/unbound
   ''
   # patchelf is only available on Linux and no patching is needed on darwin
   + lib.optionalString stdenv.isLinux ''
@@ -66,8 +68,8 @@ in stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Python library for Unbound, the validating, recursive, and caching DNS resolver";
     license = licenses.bsd3;
-    homepage = "http://www.unbound.net";
+    homepage = "https://www.unbound.net";
     maintainers = with maintainers; [ leenaars ];
-    platforms = lib.platforms.unix;
+    platforms = platforms.unix;
   };
 }
