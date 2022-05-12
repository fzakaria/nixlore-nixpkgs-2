From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/64] treewide: fix misspellings of "unnecessary"
Date: Thu, 12 May 2022 06:17:59 +0000
Message-ID: <172663.patch.fa3a7e54d909@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/fa3a7e54d909dc43e006d0e1d08e3a75152c152f
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/znapzend.nix                      | 2 +-
 nixos/modules/services/networking/searx.nix                     | 2 +-
 .../networking/instant-messengers/teamspeak/client.nix          | 2 +-
 pkgs/build-support/flutter/default.nix                          | 2 +-
 pkgs/development/libraries/stargate-libcds/default.nix          | 2 +-
 pkgs/development/python-modules/buildbot/plugins.nix            | 2 +-
 pkgs/development/python-modules/devito/default.nix              | 2 +-
 pkgs/development/python-modules/mezzanine/default.nix           | 2 +-
 pkgs/development/python-modules/segyio/default.nix              | 2 +-
 pkgs/development/tools/build-managers/cmake/setup-hook.sh       | 2 +-
 pkgs/development/tools/tapview/default.nix                      | 2 +-
 11 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
index 09e60177c390..6d2b549f4f99 100644
--- a/nixos/modules/services/backup/znapzend.nix
+++ b/nixos/modules/services/backup/znapzend.nix
@@ -372,7 +372,7 @@ in
         compressed feature which adds the options <literal>-Lce</literal> to
         the <command>zfs send</command> command. When this is enabled, make
         sure that both the sending and receiving pool have the same relevant
-        features enabled. Using <literal>-c</literal> will skip unneccessary
+        features enabled. Using <literal>-c</literal> will skip unnecessary
         decompress-compress stages, <literal>-L</literal> is for large block
         support and -e is for embedded data support. see
         <citerefentry><refentrytitle>znapzend</refentrytitle><manvolnum>1</manvolnum></citerefentry>
diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index b73f255eb9dd..0ee20f344f59 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -126,7 +126,7 @@ in
         description = ''
           Whether to run searx in uWSGI as a "vassal", instead of using its
           built-in HTTP server. This is the recommended mode for public or
-          large instances, but is unecessary for LAN or local-only use.
+          large instances, but is unnecessary for LAN or local-only use.
           <warning>
             <para>
               The built-in HTTP server logs all queries by default.
diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index 80d04eabc824..e7c7a25572cf 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
 
   installPhase =
     ''
-      # Delete unecessary libraries - these are provided by nixos.
+      # Delete unnecessary libraries - these are provided by nixos.
       rm *.so.* *.so
       rm QtWebEngineProcess
       rm qt.conf
diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 691b2c5c6e60..e717dc5bb983 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -137,7 +137,7 @@ let
       "GIT_PROXY_COMMAND" "NIX_GIT_SSL_CAINFO" "SOCKS_SERVER"
     ];
 
-    # unnecesarry
+    # unnecessary
     dontFixup = true;
 
     outputHashAlgo = if self ? vendorHash then null else "sha256";
diff --git a/pkgs/development/libraries/stargate-libcds/default.nix b/pkgs/development/libraries/stargate-libcds/default.nix
index 409d9e820fce..b74f19e1959a 100644
--- a/pkgs/development/libraries/stargate-libcds/default.nix
+++ b/pkgs/development/libraries/stargate-libcds/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   PLAT_FLAGS = lib.optionalString stdenv.isx86_64 "-mfpmath=sse -mssse3";
 
   patches = [
-    # Remove unecessary tests (valgrind, coverage)
+    # Remove unnecessary tests (valgrind, coverage)
     ./Makefile.patch
 
     # Fix for building on darwin
diff --git a/pkgs/development/python-modules/buildbot/plugins.nix b/pkgs/development/python-modules/buildbot/plugins.nix
index 62aa51e053dc..a3cbe0fe05d9 100644
--- a/pkgs/development/python-modules/buildbot/plugins.nix
+++ b/pkgs/development/python-modules/buildbot/plugins.nix
@@ -10,7 +10,7 @@
       sha256 = "sha256-boa/MWi/HAhNU3/n96i0fuoQ+jT5I+dWoe1Zd7f/Yvs=";
     };
 
-    # Remove unneccessary circular dependency on buildbot
+    # Remove unnecessary circular dependency on buildbot
     postPatch = ''
       sed -i "s/'buildbot'//" setup.py
     '';
diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
index be3358cf887b..76dbdc322b96 100644
--- a/pkgs/development/python-modules/devito/default.nix
+++ b/pkgs/development/python-modules/devito/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    # Removing unecessary dependencies
+    # Removing unnecessary dependencies
     sed -e "s/flake8.*//g" \
         -e "s/codecov.*//g" \
         -e "s/pytest.*//g" \
diff --git a/pkgs/development/python-modules/mezzanine/default.nix b/pkgs/development/python-modules/mezzanine/default.nix
index 6607dc0739de..3d1a92250f0b 100644
--- a/pkgs/development/python-modules/mezzanine/default.nix
+++ b/pkgs/development/python-modules/mezzanine/default.nix
@@ -54,7 +54,7 @@ buildPythonPackage rec {
 
   # Tests Fail Due to Syntax Warning, Fixed for v3.1.11+
   doCheck = false;
-  # sed calls will be unecessary in v3.1.11+
+  # sed calls will be unnecessary in v3.1.11+
   preConfigure = ''
     sed -i 's/==/>=/' setup.py
   '';
diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
index 546f1117e80d..c18ff5f33b9c 100644
--- a/pkgs/development/python-modules/segyio/default.nix
+++ b/pkgs/development/python-modules/segyio/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    # Removing unecessary build dependency
+    # Removing unnecessary build dependency
     substituteInPlace python/setup.py --replace "'pytest-runner'," ""
 
     # Fixing bug making one test fail in the python 3.10 build
diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
index 89e8e0e197a0..0d7abfb5f760 100755
--- a/pkgs/development/tools/build-managers/cmake/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
@@ -107,7 +107,7 @@ cmakeConfigurePhase() {
     cmakeFlags="-DCMAKE_BUILD_TYPE=${cmakeBuildType:-Release} -DCMAKE_SKIP_BUILD_RPATH=ON $cmakeFlags"
 
     # Disable user package registry to avoid potential side effects
-    # and unecessary attempts to access non-existent home folder
+    # and unnecessary attempts to access non-existent home folder
     # https://cmake.org/cmake/help/latest/manual/cmake-packages.7.html#disabling-the-package-registry
     cmakeFlags="-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON $cmakeFlags"
     cmakeFlags="-DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF $cmakeFlags"
diff --git a/pkgs/development/tools/tapview/default.nix b/pkgs/development/tools/tapview/default.nix
index 966df4bed65e..19c1113c5cd4 100644
--- a/pkgs/development/tools/tapview/default.nix
+++ b/pkgs/development/tools/tapview/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-inrxICNglZU/tup+YnHaDiVss32K2OXht/7f8lOZI4g=";
   };
 
-  # Remove unecessary `echo` checks: `/bin/echo` fails, and `echo -n` works as expected.
+  # Remove unnecessary `echo` checks: `/bin/echo` fails, and `echo -n` works as expected.
   patches = [ ./dont_check_echo.patch ];
 
   makeFlags = [ "prefix=$(out)" ];
