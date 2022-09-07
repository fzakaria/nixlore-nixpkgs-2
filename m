From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libftdi: enable strictDeps, fix build, cleanup
Date: Wed, 07 Sep 2022 19:05:01 +0000
Message-ID: <190168.patch.e536e3e822fb@nixpkgs.nixlore.dev>
In-Reply-To: <190168@nixpkgs.nixlore.dev>
References: <190168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190168/commits/e536e3e822fbaaa3f5cc8e4dcb6154b973e39520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libftdi/default.nix | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/libftdi/default.nix b/pkgs/development/libraries/libftdi/default.nix
index 68801883df9d..860f589e2244 100644
--- a/pkgs/development/libraries/libftdi/default.nix
+++ b/pkgs/development/libraries/libftdi/default.nix
@@ -9,25 +9,33 @@ stdenv.mkDerivation rec {
     sha256 = "13l39f6k6gff30hsgh0wa2z422g9pyl91rh8a8zz6f34k2sxaxii";
   };
 
+  postPatch = ''
+    # allow async mode. from ubuntu. see:
+    #   https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/libftdi/trusty/view/head:/debian/patches/04_async_mode.diff
+    substituteInPlace ./src/ftdi.c \
+      --replace "ifdef USB_CLASS_PTP" "if 0"
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ libusb-compat-0_1 ];
+
   buildInputs = [ libusb-compat-0_1 ];
 
   propagatedBuildInputs = [ libusb-compat-0_1 ];
 
-  # Hack to avoid TMPDIR in RPATHs.
-  preFixup = ''rm -rf "$(pwd)" '';
   configureFlags = lib.optional (!stdenv.isDarwin) "--with-async-mode";
 
-  # allow async mode. from ubuntu. see:
-  #   https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/trusty/libftdi/trusty/view/head:/debian/patches/04_async_mode.diff
-  patchPhase = ''
-    substituteInPlace ./src/ftdi.c \
-      --replace "ifdef USB_CLASS_PTP" "if 0"
+  preFixup = ''
+    # Hack to avoid TMPDIR in RPATHs.
+    rm -rf "$(pwd)"
   '';
 
-  meta = {
+  meta = with lib; {
     description = "A library to talk to FTDI chips using libusb";
     homepage = "https://www.intra2net.com/en/developer/libftdi/";
-    license = lib.licenses.lgpl21;
-    platforms = lib.platforms.all;
+    license = licenses.lgpl21;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ];
   };
 }
