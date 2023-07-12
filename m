From: "Simone Ruffini" <simone.ruffini.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libopenblt: init at 1.17.00
Date: Wed, 12 Jul 2023 19:57:55 +0000
Message-ID: <243137.patch.ba56fdb08fb7@nixpkgs.nixlore.dev>
In-Reply-To: <243137@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137/commits/ba56fdb08fb771525b87e36992ab0ab603e9e732
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopenblt/package.nix | 44 ++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/li/libopenblt/package.nix

diff --git a/pkgs/by-name/li/libopenblt/package.nix b/pkgs/by-name/li/libopenblt/package.nix
new file mode 100644
index 000000000000..71b37c9b808a
--- /dev/null
+++ b/pkgs/by-name/li/libopenblt/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libusb1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libopenblt";
+  version = "1.17.00";
+
+  src = fetchFromGitHub {
+    owner = "feaser";
+    repo = "openblt";
+    rev = "refs/tags/openblt_v0${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}"; # will break at version 10.x.x
+    sparseCheckout = [ "Host/Source/" ];
+    hash = "sha256-eO72zVZFFQPoo75pfeqawwYKimoLqUeqnzz/E2YvSYc=";
+  };
+
+  preConfigure = ''
+    export srcDirPwd=$(pwd) # to avoid using NIX_BUILD_TOP
+    cd ./Host/Source/LibOpenBLT/
+  '';
+
+  installPhase = ''
+    cd $srcDirPwd
+    runHook preInstall
+    install -D "Host/libopenblt.so" "$out/lib/libopenblt.so"
+    install -D "Host/Source/LibOpenBLT/openblt.h" "$out/include/openblt.h"
+    runHook postInstall
+  '';
+
+  buildInputs = [ libusb1 ];
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "API for communicating with a microcontrollers running the OpenBLT bootloader";
+    homepage = "https://www.feaser.com/openblt/doku.php?id=manual:libopenblt";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ simoneruffini ];
+  };
+})
