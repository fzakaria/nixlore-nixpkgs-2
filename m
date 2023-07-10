From: "Dominik Honnef" <dominik@honnef.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nut: build with libusb 1.0
Date: Mon, 10 Jul 2023 14:57:56 +0000
Message-ID: <242658.patch.4557a8e5e693@nixpkgs.nixlore.dev>
In-Reply-To: <242658@nixpkgs.nixlore.dev>
References: <242658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242658/commits/4557a8e5e693a471ea9f4014ca2f5b1fc3949a4a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NUT 2.8.0 adds support for, and defaults to, libusb-1.0.

(cherry picked from commit a99c630c27626d5a15ef11634d1999af63a3bdb4)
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
 
