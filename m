From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libnm: init
Date: Wed, 05 Jul 2023 20:34:49 +0000
Message-ID: <241762.patch.5f6561f6fa10@nixpkgs.nixlore.dev>
In-Reply-To: <241762@nixpkgs.nixlore.dev>
References: <241762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241762/commits/5f6561f6fa10f5c4e4c74b1d2b5a1ca419873849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/networkmanager/default.nix     | 26 +++++++++++++------
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
index a5cdc383f9ad..24640f7ce41f 100644
--- a/pkgs/tools/networking/networkmanager/default.nix
+++ b/pkgs/tools/networking/networkmanager/default.nix
@@ -51,6 +51,7 @@
 , mobile-broadband-provider-info
 , runtimeShell
 , buildPackages
+, libnmOnly ? false
 }:
 
 let
@@ -91,8 +92,8 @@ stdenv.mkDerivation rec {
     "-Dpppd=${ppp}/bin/pppd"
     "-Diptables=${iptables}/bin/iptables"
     "-Dnft=${nftables}/bin/nft"
-    "-Dmodem_manager=true"
-    "-Dnmtui=true"
+    (lib.mesonBool "modem_manager" (!libnmOnly))
+    (lib.mesonBool "nmtui" (!libnmOnly))
     "-Ddnsmasq=${dnsmasq}/bin/dnsmasq"
     "-Dqt=false"
 
@@ -145,15 +146,18 @@ stdenv.mkDerivation rec {
     ppp
     libndp
     curl
-    mobile-broadband-provider-info
+    jansson
+    dbus # used to get directory paths with pkg-config during configuration
+  ] ++ lib.optionals libnmOnly [
+    # for nmtui
+    newt
+    readline
+    # for plugins
     bluez5
     dnsmasq
-    modemmanager
-    readline
-    newt
     libsoup
-    jansson
-    dbus # used to get directory paths with pkg-config during configuration
+    mobile-broadband-provider-info
+    modemmanager
   ];
 
   propagatedBuildInputs = [ gnutls libgcrypt ];
@@ -199,6 +203,12 @@ stdenv.mkDerivation rec {
     ln -s $PWD/src/libnm-client-impl/libnm.so.0 ${placeholder "out"}/lib/libnm.so.0
   '';
 
+  # upstream does not offer a way to only compile libnm and we cannot just move libnm to a different output
+  # without regenerating the git files
+  postInstall = lib.optionalString libnmOnly ''
+    rm -rf $out/{,s}bin/
+  '';
+
   postFixup = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
     cp -r ${buildPackages.networkmanager.devdoc} $devdoc
     cp -r ${buildPackages.networkmanager.man} $man
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ffc72e80cb2..3cfd28baf120 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10687,6 +10687,8 @@ with pkgs;
 
   networkmanager = callPackage ../tools/networking/networkmanager { };
 
+  libnm = networkmanager.override { libnmOnly = true; };
+
   networkmanager-iodine = callPackage ../tools/networking/networkmanager/iodine { };
 
   networkmanager-openvpn = callPackage ../tools/networking/networkmanager/openvpn { };
