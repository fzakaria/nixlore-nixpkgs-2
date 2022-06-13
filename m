From: "yangqihuang" <yangqihuang@moonton.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libnfc: fix build on darwin
Date: Mon, 13 Jun 2022 12:39:18 +0000
Message-ID: <177512.patch.442481052a48@nixpkgs.nixlore.dev>
In-Reply-To: <177512@nixpkgs.nixlore.dev>
References: <177512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177512/commits/442481052a4819cdba2c7acce0f9e6ac45ae1475
X-GitHub-Login: hyqhyq3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnfc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libnfc/default.nix b/pkgs/development/libraries/libnfc/default.nix
index 03a9c199a680..51125420af94 100644
--- a/pkgs/development/libraries/libnfc/default.nix
+++ b/pkgs/development/libraries/libnfc/default.nix
@@ -15,9 +15,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ libusb-compat-0_1 readline ];
 
   configureFlags = [ "sysconfdir=/etc" ];
+  cmakeFlags = lib.optionals stdenv.isDarwin [ "-DLIBNFC_DRIVER_PN532_I2C=OFF" "-DLIBNFC_DRIVER_PN532_SPI=OFF" ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Open source library libnfc for Near Field Communication";
     license = licenses.gpl3;
     homepage = "https://github.com/nfc-tools/libnfc";
