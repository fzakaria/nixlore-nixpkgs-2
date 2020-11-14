From: "Sebastien Braun" <sebastien@sebbraun.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] batik: replace builder script by installPhase
Date: Sat, 14 Nov 2020 20:38:50 +0000
Message-ID: <103838.patch.26fa0edfd993@nixpkgs.nixlore.dev>
In-Reply-To: <103838@nixpkgs.nixlore.dev>
References: <103838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103838/commits/26fa0edfd993df62b1beca1fce54ec402d4a13dc
X-GitHub-Login: braunse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/batik/builder.sh  | 7 -------
 pkgs/applications/graphics/batik/default.nix | 8 ++++++--
 2 files changed, 6 insertions(+), 9 deletions(-)
 delete mode 100755 pkgs/applications/graphics/batik/builder.sh

diff --git a/pkgs/applications/graphics/batik/builder.sh b/pkgs/applications/graphics/batik/builder.sh
deleted file mode 100755
index be8e6985ea26..000000000000
--- a/pkgs/applications/graphics/batik/builder.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-set -e
-
-source $stdenv/setup
-
-tar xzvf $src
-mkdir $out
-mv batik-* $out/batik
diff --git a/pkgs/applications/graphics/batik/default.nix b/pkgs/applications/graphics/batik/default.nix
index 594508dfb043..52a2589b409c 100644
--- a/pkgs/applications/graphics/batik/default.nix
+++ b/pkgs/applications/graphics/batik/default.nix
@@ -1,10 +1,9 @@
-{stdenv, fetchurl, unzip}:
+{stdenv, fetchurl}:
 
 stdenv.mkDerivation rec {
   pname = "batik";
   version = "1.13";
 
-  builder = ./builder.sh;
   src = fetchurl {
     url = "mirror://apache/xmlgraphics/batik/binaries/batik-bin-${version}.tar.gz";
     sha256 = "16sq90nbs6psgm3xz30sbs6r5dnpd3qzsvr1xvnp4yipwjcmhmkw";
@@ -16,4 +15,9 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = platforms.unix;
   };
+
+  installPhase = ''
+    mkdir $out
+    cp -r * $out/
+  '';
 }
