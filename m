From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal_2: add patch for CVE-2019-17546
Date: Sat, 30 Jan 2021 12:55:22 +0000
Message-ID: <111308.patch.eeb7deebfa9c@nixpkgs.nixlore.dev>
In-Reply-To: <111308@nixpkgs.nixlore.dev>
References: <111308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111308/commits/eeb7deebfa9cd8e0b29f17fdcb5da19a39c6a909
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdal/2.4.0.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/gdal/2.4.0.nix b/pkgs/development/libraries/gdal/2.4.0.nix
index 9cb9c448c1d2..b309ac6e6cc5 100644
--- a/pkgs/development/libraries/gdal/2.4.0.nix
+++ b/pkgs/development/libraries/gdal/2.4.0.nix
@@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
       stripLen = 1;
       sha256 = "06h88a659jcqf6ps1m91qy78s6s9krbkwnz28f5qh7032vlp6qpw";
     })
+    (fetchpatch {
+      name = "CVE-2019-17546.patch";
+      url = "https://github.com/OSGeo/gdal/commit/21674033ee246f698887604c7af7ba1962a40ddf.patch";
+      stripLen = 1;
+      sha256 = "095888k0cyxh120jsr319pm23hgv977b8i9kc1zxwz37ci3nis3g";
+    })
   ];
 
   buildInputs = [ unzip libjpeg libtiff libgeotiff libpng proj openssl sqlite
