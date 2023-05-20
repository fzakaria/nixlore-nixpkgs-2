From: "Dominik Honnef" <dominik@honnef.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nut: build with libusb 1.0
Date: Sat, 20 May 2023 14:34:12 +0000
Message-ID: <233031.patch.a99c630c2762@nixpkgs.nixlore.dev>
In-Reply-To: <233031@nixpkgs.nixlore.dev>
References: <233031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233031/commits/a99c630c27626d5a15ef11634d1999af63a3bdb4
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NUT 2.8.0 adds support for, and defaults to, libusb-1.0.
---
 pkgs/applications/misc/nut/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
index 4243dd50b87c..275d6bd3d84b 100644
--- a/pkgs/applications/misc/nut/default.nix
+++ b/pkgs/applications/misc/nut/default.nix
@@ -9,7 +9,7 @@
 , i2c-tools
 , libmodbus
 , libtool
-, libusb-compat-0_1
+, libusb1
 , makeWrapper
 , neon
 , net-snmp
@@ -34,14 +34,14 @@ stdenv.mkDerivation rec {
       src = ./hardcode-paths.patch;
       avahi = "${avahi}/lib";
       freeipmi = "${freeipmi}/lib";
-      libusb = "${libusb-compat-0_1}/lib";
+      libusb = "${libusb1}/lib";
       neon = "${neon}/lib";
       libmodbus = "${libmodbus}/lib";
       netsnmp = "${net-snmp.lib}/lib";
     })
   ];
 
-  buildInputs = [ neon libusb-compat-0_1 openssl udev avahi freeipmi libmodbus i2c-tools net-snmp gd ];
+  buildInputs = [ neon libusb1 openssl udev avahi freeipmi libmodbus i2c-tools net-snmp gd ];
 
   nativeBuildInputs = [ autoreconfHook libtool pkg-config makeWrapper ];
 
