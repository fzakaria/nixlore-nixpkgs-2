From: "Lila" <lila91142@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libusb1: Fix for pkgsMusl
Date: Sat, 23 May 2020 15:05:17 +0000
Message-ID: <88692.patch.18eff2d1cff3@nixpkgs.nixlore.dev>
In-Reply-To: <88692@nixpkgs.nixlore.dev>
References: <88692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88692/commits/18eff2d1cff3238d08ce66532c9c6b0f251801c0
X-GitHub-Login: Aver1y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reintroduces the changes from 370d483 after they were probably accidentally
removed in b3862e2.
---
 pkgs/development/libraries/libusb1/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
index 650238141718..5d6a20b13a4d 100644
--- a/pkgs/development/libraries/libusb1/default.nix
+++ b/pkgs/development/libraries/libusb1/default.nix
@@ -33,7 +33,9 @@ stdenv.mkDerivation rec {
 
   NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isLinux "-lgcc_s";
 
-  preFixup = stdenv.lib.optionalString stdenv.isLinux ''
+  configureFlags = stdenv.lib.optional (!enableSystemd) "--disable-udev";
+
+  preFixup = stdenv.lib.optionalString enableSystemd ''
     sed 's,-ludev,-L${stdenv.lib.getLib systemd}/lib -ludev,' -i $out/lib/libusb-1.0.la
   '';
 
