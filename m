From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal_2: add patch for CVE-2019-17546
Date: Sat, 30 Jan 2021 14:38:58 +0000
Message-ID: <111315.patch.d59ec29d3e9f@nixpkgs.nixlore.dev>
In-Reply-To: <111315@nixpkgs.nixlore.dev>
References: <111315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111315/commits/d59ec29d3e9f97b8693187fbf4270f2a3ed43c3e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdal/2.4.0.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/gdal/2.4.0.nix b/pkgs/development/libraries/gdal/2.4.0.nix
index d3505679e4d0..9929c14596a8 100644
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
