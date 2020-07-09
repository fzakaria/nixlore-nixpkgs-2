From: "Leo Gaskin" <leo.gaskin@le0.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] netdata: facilitate building netdata with cloud support
Date: Thu, 09 Jul 2020 10:21:47 +0000
Message-ID: <92782.patch.e60b62df6a68@nixpkgs.nixlore.dev>
In-Reply-To: <92782@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782/commits/e60b62df6a687418d31ad2d5928444ddee251685
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a `withCloud` option to the netdata package. When
enabled it allows the netdata agent to communicate with the netdata
cloud.

Other than that, we unconditionally wrap the `netdata-claim.sh` script
with a path to openssl and no longer remove the `sbin` output as it is
required by the script.
---
 pkgs/tools/system/netdata/default.nix   | 21 ++++++++++------
 pkgs/tools/system/netdata/mosquitto.nix | 33 +++++++++++++++++++++++++
 2 files changed, 46 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/tools/system/netdata/mosquitto.nix

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 44c5e42a4906..66ee4bfc23a9 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, callPackage, fetchFromGitHub, autoreconfHook, pkg-config
+{ lib, stdenv, callPackage, fetchFromGitHub, makeWrapper, autoreconfHook, pkg-config
 , CoreFoundation, IOKit, libossp_uuid
 , curl, libcap,  libuuid, lm_sensors, zlib, fetchpatch
 , nixosTests
@@ -7,6 +7,7 @@
 , withIpmi ? (!stdenv.isDarwin), freeipmi
 , withNetfilter ? (!stdenv.isDarwin), libmnl, libnetfilter_acct
 , withSsl ? true, openssl
+, withCloud ? true, libwebsockets_3_2, json_c
 , withDebug ? false
 }:
 
@@ -14,6 +15,7 @@ with lib;
 
 let
   go-d-plugin = callPackage ./go.d.plugin.nix {};
+  mosquitto = callPackage ./mosquitto.nix {};
 in stdenv.mkDerivation rec {
   version = "1.28.0";
   pname = "netdata";
@@ -25,8 +27,9 @@ in stdenv.mkDerivation rec {
     sha256 = "1266jbfw55r1zh00xi6c90j2fs9hw8hmsb7686rh04l8mffny9f4";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [ autoreconfHook pkg-config makeWrapper ];
   buildInputs = [ curl.dev zlib.dev ]
+    ++ optionals withCloud [ json_c libwebsockets_3_2 ]
     ++ optionals stdenv.isDarwin [ CoreFoundation IOKit libossp_uuid ]
     ++ optionals (!stdenv.isDarwin) [ libcap.dev libuuid.dev ]
     ++ optionals withCups [ cups ]
@@ -58,18 +61,20 @@ in stdenv.mkDerivation rec {
     ''}
   '';
 
-  preConfigure = optionalString (!stdenv.isDarwin) ''
+  preConfigure = optionalString withCloud ''
+    mkdir -p externaldeps
+    cp -r "${mosquitto}/lib" externaldeps/mosquitto;
+    cp -r "${libwebsockets_3_2}/lib" externaldeps/libwebsockets;
+  '' + optionalString (!stdenv.isDarwin) ''
     substituteInPlace collectors/python.d.plugin/python_modules/third_party/lm_sensors.py \
       --replace 'ctypes.util.find_library("sensors")' '"${lm_sensors.out}/lib/libsensors${stdenv.hostPlatform.extensions.sharedLibrary}"'
   '';
 
-  configureFlags = [
-    "--localstatedir=/var"
-    "--sysconfdir=/etc"
-  ];
+  configureFlags = [ "--localstatedir=/var" "--sysconfdir=/etc" ]
+    ++ optional withCloud "--enable-cloud";
 
   postFixup = ''
-    rm -r $out/sbin
+    wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${openssl}/bin
   '';
 
   passthru.tests.netdata = nixosTests.netdata;
diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
new file mode 100644
index 000000000000..60ebd4f62a8a
--- /dev/null
+++ b/pkgs/tools/system/netdata/mosquitto.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, c-ares, cmake, libwebsockets_3_2, openssl }:
+
+stdenv.mkDerivation rec {
+  pname = "mosquitto";
+  version = "1.6.8_Netdata-4";
+
+  src = fetchFromGitHub {
+    owner = "netdata";
+    repo = "mosquitto";
+    rev = "v.${version}";
+    sha256 = "06vb9pndw3zwfnh4a8rwafdkrz00kq01vngl0zq32y74h16pp2zb";
+  };
+
+  buildInputs = [ c-ares libwebsockets_3_2 openssl ];
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DWITH_THREADING=YES"
+    "-DWITH_WEBSOCKETS=YES"
+    "-DWITH_STATIC_LIBRARIES=YES"
+    "-DWITH_DOCS=NO"
+  ];
+
+  buildPhase = ''
+    cd lib
+    make install
+  '';
+
+  postInstall = ''
+    cp $out/lib/libmosquitto_static.a $out/lib/libmosquitto.a
+    cp $out/include/mosquitto.h $out/lib/mosquitto.h
+  '';
+}
