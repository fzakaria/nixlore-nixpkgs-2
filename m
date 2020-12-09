From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbc: 1.4 -> 1.5
Date: Wed, 09 Dec 2020 14:02:10 +0000
Message-ID: <106450.patch.841fc9944ec2@nixpkgs.nixlore.dev>
In-Reply-To: <106450@nixpkgs.nixlore.dev>
References: <106450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106450/commits/841fc9944ec2a9802a83eb10680b116fc91a883d
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sbc/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/sbc/default.nix b/pkgs/development/libraries/sbc/default.nix
index d3710043e6f6..cf35e8b1adc2 100644
--- a/pkgs/development/libraries/sbc/default.nix
+++ b/pkgs/development/libraries/sbc/default.nix
@@ -1,11 +1,12 @@
 { stdenv, fetchurl, pkgconfig, libsndfile }:
 
 stdenv.mkDerivation rec {
-  name = "sbc-1.4";
+  pname = "sbc";
+  version = "1.5";
 
   src = fetchurl {
-    url = "http://www.kernel.org/pub/linux/bluetooth/${name}.tar.xz";
-    sha256 = "1jal98pnrjkzxlkiqy0ykh4qmgnydz9bmsp1jn581p5kddpg92si";
+    url = "http://www.kernel.org/pub/linux/bluetooth/${pname}-${version}.tar.xz";
+    sha256 = "1liig5856crb331dps18mp0s13zbkv7yh007zqhq97m94fcddfhc";
   };
 
   nativeBuildInputs = [ pkgconfig ];
@@ -14,6 +15,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "SubBand Codec Library";
     homepage = "http://www.bluez.org/";
+    maintainers = with maintainers; [ gebner ];
     license = licenses.gpl2;
     platforms = platforms.linux;
   };
