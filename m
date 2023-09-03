From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptowatch-desktop: 0.5.0 -> 0.7.1
Date: Sun, 03 Sep 2023 12:18:51 +0000
Message-ID: <253108.patch.48a0c7d771b9@nixpkgs.nixlore.dev>
In-Reply-To: <253108@nixpkgs.nixlore.dev>
References: <253108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253108/commits/48a0c7d771b9d419bf5fad150fd844ed529fbca5
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/finance/cryptowatch/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/finance/cryptowatch/default.nix b/pkgs/applications/finance/cryptowatch/default.nix
index 4bf7a1a0b4f35..08c260c8b8678 100644
--- a/pkgs/applications/finance/cryptowatch/default.nix
+++ b/pkgs/applications/finance/cryptowatch/default.nix
@@ -11,15 +11,16 @@
 , libXrandr
 , udev
 , unzip
+, alsa-lib
 }:
 
 stdenv.mkDerivation rec {
   pname = "cryptowatch-desktop";
-  version = "0.5.0";
+  version = "0.7.1";
 
   src = fetchurl {
     url = "https://cryptowat.ch/desktop/download/linux/${version}";
-    sha256 = "0lr5fsd0f44b1v9f2dvx0a0lmz9dyivyz5d98qx2gcv3jkngw34v";
+    hash = "sha256-ccyHfjp00CgQH+3SiDWx9yE1skOj0RWxnBomHWY/IaU=";
   };
 
   unpackPhase = "unzip $src";
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     dbus
     udev
+    alsa-lib
   ];
 
   sourceRoot = ".";
@@ -53,6 +55,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    maintainers = with maintainers; [ livnev ];
+    maintainers = with maintainers; [ livnev kashw2 ];
   };
 }
